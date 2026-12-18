-module(hrld_poller_tests).
-include_lib("eunit/include/eunit.hrl").

start(Script) ->
    Self = self(),
    {ok, Pid} = hrld_poller:start_link(
                  #{id => fake, module => hrld_fake_source, auto => false,
                    config => #{script => Script},
                    sink => fun(Obs) -> Self ! {sink, Obs} end}),
    unlink(Pid),
    Pid.

skips_unchanged_payload_test() ->
    Pid = start([<<"100@T1">>, <<"100@T1">>, <<"200@T2">>]),
    ?assertEqual({ok, 1}, hrld_poller:poll_now(fake)),
    ?assertEqual(unchanged, hrld_poller:poll_now(fake)),
    ?assertEqual({ok, 1}, hrld_poller:poll_now(fake)),
    ?assertMatch([{sink, [#{value := 100.0}]}, {sink, [#{value := 200.0}]}], drain()),
    gen_server:stop(Pid).

errors_do_not_reach_sink_test() ->
    Pid = start([error, <<"bad">>, <<"5@T1">>]),
    ?assertEqual({error, scripted}, hrld_poller:poll_now(fake)),
    ?assertEqual({error, {parse, bad}}, hrld_poller:poll_now(fake)),
    ?assertEqual({ok, 1}, hrld_poller:poll_now(fake)),
    ?assertMatch([{sink, [#{value := 5.0}]}], drain()),
    gen_server:stop(Pid).

drain() ->
    receive {sink, _} = M -> [M | drain()] after 0 -> [] end.
