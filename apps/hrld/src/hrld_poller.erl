%% One poller per source: fetch on a timer, skip unchanged payloads, parse,
%% and push observations to a sink (the engine by default).
-module(hrld_poller).
-behaviour(gen_server).

-export([start_link/1, poll_now/1]).
-export([init/1, handle_call/3, handle_cast/2, handle_info/2]).

-define(MIN_RETRY_MS, 30000).

start_link(#{id := Id} = Spec) ->
    gen_server:start_link({local, name(Id)}, ?MODULE, Spec, []).

poll_now(Id) ->
    gen_server:call(name(Id), poll_now, 60000).

name(Id) -> list_to_atom("hrld_poller_" ++ atom_to_list(Id)).

init(#{module := Mod} = Spec) ->
    {ok, Src} = Mod:init(maps:get(config, Spec, #{})),
    State = #{id => maps:get(id, Spec),
              module => Mod,
              src => Src,
              interval => maps:get(interval_ms, Spec, 900000),
              sink => maps:get(sink, Spec, fun hrld_engine:ingest/1),
              auto => maps:get(auto, Spec, true),
              last_hash => undefined,
              failures => 0},
    case maps:get(auto, State) of
        true -> self() ! poll;
        false -> ok
    end,
    {ok, State}.

handle_call(poll_now, _From, State) ->
    {Result, State1} = poll(State),
    {reply, Result, State1}.

handle_cast(_Msg, State) ->
    {noreply, State}.

handle_info(poll, State) ->
    {Result, State1} = poll(State),
    _ = schedule(Result, State1),
    {noreply, State1};
handle_info(_Msg, State) ->
    {noreply, State}.

poll(#{module := Mod, src := Src} = State) ->
    case Mod:fetch(Src) of
        {ok, Payloads, Src1} ->
            handle_payloads(Payloads, State#{src := Src1, failures := 0});
        {error, Reason, Src1} ->
            fail(Reason, State#{src := Src1})
    end.

handle_payloads(Payloads, #{last_hash := Last} = State) ->
    case crypto:hash(sha256, Payloads) of
        Last ->
            {unchanged, State};
        Hash ->
            %% TODO: store raw payloads (source_fetches) before parsing.
            case parse_all(Payloads, State, []) of
                {ok, Obs} ->
                    (maps:get(sink, State))(Obs),
                    {{ok, length(Obs)}, State#{last_hash := Hash}};
                {error, Reason} ->
                    fail({parse, Reason}, State)
            end
    end.

parse_all([], _State, Acc) ->
    {ok, lists:append(lists:reverse(Acc))};
parse_all([P | Rest], #{module := Mod, src := Src} = State, Acc) ->
    case Mod:parse(P, Src) of
        {ok, Obs} -> parse_all(Rest, State, [Obs | Acc]);
        {error, _} = E -> E
    end.

fail(Reason, #{id := Id, failures := F} = State) ->
    F1 = F + 1,
    Level = case F1 >= 3 of true -> error; false -> warning end,
    %% Self-monitoring hook: error level is what should page the operator.
    logger:log(Level, "hrld source ~p failed (~p in a row): ~p", [Id, F1, Reason]),
    {{error, Reason}, State#{failures := F1}}.

schedule(_, #{auto := false}) ->
    ok;
schedule({error, _}, #{interval := I, failures := F}) ->
    Backoff = min(I, ?MIN_RETRY_MS * (1 bsl min(F - 1, 10))),
    erlang:send_after(Backoff, self(), poll);
schedule(_, #{interval := I}) ->
    erlang:send_after(I, self(), poll).
