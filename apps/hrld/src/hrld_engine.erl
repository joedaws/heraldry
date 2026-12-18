%% The engine: keeps recent history per subject+metric, evaluates rules on
%% each new observation, and hands fired alerts to notifiers exactly once.
%%
%% State is in memory for this skeleton. The Postgres version keeps the
%% same shape: observations, rules, alerts (unique dedupe_key) and a
%% deliveries queue (see priv/sql/001_init.sql).
-module(hrld_engine).
-behaviour(gen_server).

-export([start_link/1, ingest/1, set_rules/1, history/2, sync/0]).
-export([init/1, handle_call/3, handle_cast/2]).

-define(HISTORY_LEN, 48).

start_link(Opts) ->
    gen_server:start_link({local, ?MODULE}, ?MODULE, Opts, []).

-spec ingest([hrld_source:observation()]) -> ok.
ingest(Observations) ->
    gen_server:cast(?MODULE, {ingest, Observations}).

set_rules(Rules) ->
    gen_server:call(?MODULE, {set_rules, Rules}).

history(Subject, Metric) ->
    gen_server:call(?MODULE, {history, Subject, Metric}).

%% Returns once all earlier casts are processed (handy in tests).
sync() ->
    gen_server:call(?MODULE, sync).

init(Opts) ->
    {ok, #{rules => maps:get(rules, Opts, []),
           notifiers => maps:get(notifiers, Opts, #{log => hrld_notify_log}),
           history => #{},
           sent => #{}}}.

handle_call({set_rules, Rules}, _From, State) ->
    {reply, ok, State#{rules := Rules}};
handle_call({history, Subject, Metric}, _From, #{history := H} = State) ->
    {reply, maps:get({Subject, Metric}, H, []), State};
handle_call(sync, _From, State) ->
    {reply, ok, State}.

handle_cast({ingest, Observations}, State) ->
    Sorted = lists:sort(fun(A, B) -> maps:get(observed_at, A) =< maps:get(observed_at, B) end,
                        Observations),
    {noreply, lists:foldl(fun observe/2, State, Sorted)}.

observe(Obs, #{history := H} = State) ->
    Key = {maps:get(subject, Obs), maps:get(metric, Obs)},
    Hist = maps:get(Key, H, []),
    case is_new(Obs, Hist) of
        false ->
            State;  %% re-poll of a reading we already have
        true ->
            Hist1 = lists:sublist([Obs | Hist], ?HISTORY_LEN),
            evaluate(Obs, Hist1, State#{history := H#{Key => Hist1}})
    end.

%% ISO 8601 UTC strings in one format compare correctly as binaries.
is_new(_, []) -> true;
is_new(#{observed_at := T}, [#{observed_at := Last} | _]) -> T > Last.

evaluate(Obs, Hist, #{rules := Rules} = State) ->
    lists:foldl(
      fun(Rule, Acc) ->
              case hrld_rules:matches(Rule, Obs) andalso hrld_rules:eval(Rule, Hist) of
                  {fire, Alert} -> dispatch(Alert, Acc);
                  _ -> Acc
              end
      end, State, Rules).

dispatch(#{dedupe_key := K} = Alert, #{sent := Sent, notifiers := Ns} = State) ->
    case maps:is_key(K, Sent) of
        true ->
            State;
        false ->
            lists:foreach(fun(Ch) -> deliver(Ch, Alert, Ns) end, maps:get(channels, Alert)),
            State#{sent := Sent#{K => true}}
    end.

deliver(Channel, Alert, Notifiers) ->
    case maps:get(Channel, Notifiers, undefined) of
        undefined ->
            logger:warning("hrld: no notifier for channel ~p", [Channel]);
        Spec ->
            {Mod, Opts} = case Spec of {M, O} -> {M, O}; M -> {M, #{}} end,
            try Mod:deliver(Alert, Opts)
            catch C:R:St ->
                    logger:error("hrld: notifier ~p failed: ~p:~p ~p", [Mod, C, R, St])
            end
    end.
