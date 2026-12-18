%% Test source: returns scripted payloads in order, then repeats the last.
-module(hrld_fake_source).
-behaviour(hrld_source).
-export([init/1, fetch/1, parse/2]).

init(#{script := Script}) -> {ok, #{script => Script}}.

fetch(#{script := [error | Rest]} = S) -> {error, scripted, S#{script := Rest}};
fetch(#{script := [P]} = S) -> {ok, [P], S};
fetch(#{script := [P | Rest]} = S) -> {ok, [P], S#{script := Rest}}.

parse(<<"bad">>, _) -> {error, bad};
parse(P, _) ->
    [V, At] = binary:split(P, <<"@">>),
    {ok, [#{source => fake, subject => <<"S">>, metric => discharge_cfs,
            value => binary_to_integer(V) * 1.0, observed_at => At, meta => #{}}]}.
