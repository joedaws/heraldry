-module(hrld_src_usgs_tests).
-include_lib("eunit/include/eunit.hrl").

fixture() ->
    Dir = filename:dirname(code:which(?MODULE)),
    Candidates = [filename:join([Dir, "fixtures", "usgs_latest_continuous.json"]),
                  filename:join([Dir, "..", "test", "fixtures", "usgs_latest_continuous.json"]),
                  "apps/hrld/test/fixtures/usgs_latest_continuous.json",
                  "test/fixtures/usgs_latest_continuous.json"],
    [Path | _] = [P || P <- Candidates, filelib:is_file(P)],
    {ok, Bin} = file:read_file(Path),
    Bin.

state(Params) ->
    {ok, S} = hrld_src_usgs:init(#{sites => [<<"USGS-03497300">>], parameters => Params}),
    S.

parses_discharge_and_temp_test() ->
    {ok, Obs} = hrld_src_usgs:parse(fixture(), state([<<"00060">>, <<"00010">>])),
    ?assertEqual(2, length(Obs)),
    [Q] = [O || O = #{metric := discharge_cfs} <- Obs],
    ?assertMatch(#{source := usgs, subject := <<"USGS-03497300">>, value := 612.0,
                   observed_at := <<"2026-12-18T14:30:00+00:00">>,
                   meta := #{unit := <<"ft^3/s">>, approval := <<"Provisional">>}}, Q),
    [T] = [O || O = #{metric := water_temp_c} <- Obs],
    ?assertEqual(7.4, maps:get(value, T)).

skips_unrequested_and_null_values_test() ->
    {ok, Obs} = hrld_src_usgs:parse(fixture(), state([<<"00060">>, <<"00065">>])),
    %% 00060 at 14:30 + 00065; the null (iced) 00060 reading is dropped.
    ?assertEqual(lists:sort([discharge_cfs, gage_height_ft]),
                 lists:sort([M || #{metric := M} <- Obs])).

bad_payload_test() ->
    ?assertMatch({error, _}, hrld_src_usgs:parse(<<"not json">>, state([<<"00060">>]))),
    ?assertEqual({error, no_features}, hrld_src_usgs:parse(<<"{}">>, state([<<"00060">>]))).
