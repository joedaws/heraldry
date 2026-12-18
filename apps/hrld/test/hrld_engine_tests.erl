-module(hrld_engine_tests).
-include_lib("eunit/include/eunit.hrl").

obs(V, At) ->
    #{source => usgs, subject => <<"S">>, metric => discharge_cfs, value => V,
      observed_at => At, meta => #{}}.

%% Starts the engine in the test process so alerts arrive in its mailbox.
start_engine() ->
    Rule = #{id => <<"r1">>, user_id => <<"u1">>, subject => <<"S">>,
             metric => discharge_cfs, op => above, threshold => 500.0,
             confirm => 2, channels => [test]},
    {ok, Pid} = hrld_engine:start_link(
                  #{rules => [Rule],
                    notifiers => #{test => {hrld_notify_pid, #{pid => self()}}}}),
    unlink(Pid),
    Pid.

alerts_once_per_crossing_test() ->
    Pid = start_engine(),
    try alerts_once_per_crossing() after gen_server:stop(Pid) end.

alerts_once_per_crossing() ->
    %% Out-of-order batch: the engine sorts by time.
    hrld_engine:ingest([obs(600.0, <<"T02">>), obs(400.0, <<"T01">>)]),
    hrld_engine:ingest([obs(650.0, <<"T03">>)]),
    %% Re-poll of known readings must not re-alert.
    hrld_engine:ingest([obs(600.0, <<"T02">>), obs(650.0, <<"T03">>)]),
    ok = hrld_engine:sync(),
    receive {alert, A} ->
            ?assertMatch(#{kind := crossed_above, dedupe_key := {<<"r1">>, <<"T02">>}}, A),
            ?assertMatch(<<"S flow (cfs) rose above 500: now 650 at T03.", _/binary>>,
                         hrld_notify:format(A))
    after 1000 -> ?assert(false)
    end,
    receive {alert, _} -> ?assert(false) after 50 -> ok end,
    ?assertEqual(3, length(hrld_engine:history(<<"S">>, discharge_cfs))).
