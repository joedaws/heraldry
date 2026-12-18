-module(hrld_json_tests).
-include_lib("eunit/include/eunit.hrl").

decode_test() ->
    ?assertEqual(#{<<"a">> => [1, 2.5, true, false, null], <<"b">> => <<"x\"y">>},
                 hrld_json:decode(<<" {\"a\": [1, 2.5, true, false, null], \"b\": \"x\\\"y\"} ">>)),
    ?assertEqual([], hrld_json:decode(<<"[]">>)),
    ?assertEqual(#{}, hrld_json:decode(<<"{}">>)),
    ?assertEqual(<<"é"/utf8>>, hrld_json:decode(<<"\"\\u00e9\"">>)),
    ?assertEqual(-1.0e3, hrld_json:decode(<<"-1e3">>)).

invalid_test() ->
    ?assertError(_, hrld_json:decode(<<"{\"a\":}">>)).
