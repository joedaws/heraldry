%% Pure rule evaluation: no processes, no I/O, easy to test.
%%
%% A rule:
%%   #{id, user_id, subject, metric, op, threshold, confirm, channels}
%%   op = above | below   numeric threshold crossing (edge-triggered)
%%      | changed         value differs from the previous observation
%%   (Planned: new_item for "a new record appeared" sources such as
%%    permits or bids, and days_before for date reminders.)
%%
%% History is a newest-first list of observations for one subject+metric.
-module(hrld_rules).
-export([matches/2, eval/2]).

-type rule() :: map().
-type alert() :: map().
-export_type([rule/0, alert/0]).

-spec matches(rule(), hrld_source:observation()) -> boolean().
matches(#{subject := S, metric := M}, #{subject := S, metric := M}) -> true;
matches(_, _) -> false.

-spec eval(rule(), [hrld_source:observation()]) -> {fire, alert()} | quiet.
eval(#{op := Op, threshold := T} = Rule, History) when Op =:= above; Op =:= below ->
    %% Fire only on a real crossing: the newest N readings are past the
    %% threshold and the one before them is not. N > 1 skips one-off spikes
    %% in provisional data; requiring a prior "not past" reading means a
    %% river already high when the rule is created does not alert at once.
    N = maps:get(confirm, Rule, 2),
    case History of
        _ when length(History) < N + 1 ->
            quiet;
        _ ->
            {Recent, [Prior | _]} = lists:split(N, History),
            case lists:all(fun(O) -> past(Op, O, T) end, Recent)
                 andalso not past(Op, Prior, T) of
                true ->
                    Crossing = lists:last(Recent),
                    {fire, alert(Rule, hd(History), crossed(Op),
                                 maps:get(observed_at, Crossing))};
                false ->
                    quiet
            end
    end;
eval(#{op := changed} = Rule, [Newest, Previous | _]) ->
    case maps:get(value, Newest) =/= maps:get(value, Previous) of
        true -> {fire, alert(Rule, Newest, changed, maps:get(observed_at, Newest))};
        false -> quiet
    end;
eval(_, _) ->
    quiet.

past(above, #{value := V}, T) -> V > T;
past(below, #{value := V}, T) -> V < T.

crossed(above) -> crossed_above;
crossed(below) -> crossed_below.

%% dedupe_key is stable across restarts and re-polls: one rule, one event.
alert(Rule, Obs, Kind, EventAt) ->
    #{rule_id => maps:get(id, Rule),
      user_id => maps:get(user_id, Rule, undefined),
      channels => maps:get(channels, Rule, [log]),
      kind => Kind,
      threshold => maps:get(threshold, Rule, undefined),
      observation => Obs,
      dedupe_key => {maps:get(id, Rule), EventAt}}.
