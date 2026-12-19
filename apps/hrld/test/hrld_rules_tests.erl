-module(hrld_rules_tests).
-include_lib("eunit/include/eunit.hrl").

obs(V, Min) ->
    #{source => usgs, subject => <<"S">>, metric => discharge_cfs, value => V,
      observed_at => iolist_to_binary(io_lib:format("2026-12-18T14:~2..0B:00+00:00", [Min])),
      meta => #{}}.

%% History is newest first; build it from oldest-first values for readability.
hist(Vals) ->
    lists:reverse([obs(V, I) || {I, V} <- lists:zip(lists:seq(0, length(Vals) - 1), Vals)]).

above(Confirm) ->
    #{id => <<"r1">>, user_id => <<"u1">>, subject => <<"S">>, metric => discharge_cfs,
      op => above, threshold => 500.0, confirm => Confirm, channels => [log]}.

fires_after_confirmed_crossing_test() ->
    ?assertMatch({fire, #{kind := crossed_above,
                          dedupe_key := {<<"r1">>, <<"2026-12-18T14:01:00+00:00">>}}},
                 hrld_rules:eval(above(2), hist([400.0, 600.0, 650.0]))).

single_spike_is_ignored_test() ->
    ?assertEqual(quiet, hrld_rules:eval(above(2), hist([400.0, 600.0]))),
    ?assertEqual(quiet, hrld_rules:eval(above(2), hist([400.0, 600.0, 450.0]))).

no_alert_while_staying_above_test() ->
    ?assertEqual(quiet, hrld_rules:eval(above(2), hist([400.0, 600.0, 650.0, 700.0]))).

already_high_at_start_does_not_fire_test() ->
    ?assertEqual(quiet, hrld_rules:eval(above(2), hist([600.0, 650.0, 700.0]))).

confirm_one_fires_immediately_test() ->
    ?assertMatch({fire, _}, hrld_rules:eval(above(1), hist([400.0, 501.0]))).

below_test() ->
    Rule = (above(2))#{op := below, threshold := 15.5},
    ?assertMatch({fire, #{kind := crossed_below}},
                 hrld_rules:eval(Rule, hist([20.0, 15.0, 14.0]))).

changed_test() ->
    Rule = #{id => <<"c">>, subject => <<"S">>, metric => discharge_cfs, op => changed},
    ?assertMatch({fire, #{kind := changed}}, hrld_rules:eval(Rule, hist([1.0, 2.0]))),
    ?assertEqual(quiet, hrld_rules:eval(Rule, hist([2.0, 2.0]))),
    ?assertEqual(quiet, hrld_rules:eval(Rule, hist([2.0]))).

matches_test() ->
    ?assert(hrld_rules:matches(above(2), obs(1.0, 0))),
    ?assertNot(hrld_rules:matches(above(2), (obs(1.0, 0))#{subject := <<"other">>})),
    ?assertNot(hrld_rules:matches(above(2), (obs(1.0, 0))#{metric := water_temp_c})).

%% new_item ------------------------------------------------------------

item(Subject, Code) ->
    #{source => knox_inspections, subject => Subject, metric => inspection,
      value => <<"Scheduled">>, observed_at => <<"2026-09-25T00:00:00Z">>,
      meta => #{permit_kind => <<"IRC-NEW">>, code => Code}}.

new_house_final() ->
    #{id => <<"r9">>, op => new_item, metric => inspection, source => knox_inspections,
      where => #{permit_kind => [<<"IRC-NEW">>], code => [<<"960">>]}, channels => [log]}.

new_item_matches_on_metric_and_where_test() ->
    R = new_house_final(),
    ?assert(hrld_rules:matches(R, item(<<"P1/960">>, <<"960">>))),
    ?assertNot(hrld_rules:matches(R, item(<<"P1/245">>, <<"245">>))),
    ?assertNot(hrld_rules:matches(R, (item(<<"P1/960">>, <<"960">>))#{source := usgs})),
    ?assertNot(hrld_rules:matches(R, (item(<<"P1/960">>, <<"960">>))#{metric := discharge_cfs})),
    ?assert(hrld_rules:matches(maps:remove(where, R), item(<<"P1/245">>, <<"245">>))).

new_item_fires_once_per_subject_test() ->
    R = new_house_final(),
    First = item(<<"P1/960">>, <<"960">>),
    ?assertMatch({fire, #{kind := new_item, dedupe_key := {<<"r9">>, <<"P1/960">>}}},
                 hrld_rules:eval(R, [First])),
    Again = First#{observed_at := <<"2026-09-26T00:00:00Z">>},
    ?assertEqual(quiet, hrld_rules:eval(R, [Again, First])).

new_item_formats_test() ->
    {fire, A} = hrld_rules:eval(new_house_final(), [item(<<"P1/960">>, <<"960">>)]),
    ?assertMatch(<<"P1/960 inspection is new: now Scheduled", _/binary>>, hrld_notify:format(A)).
