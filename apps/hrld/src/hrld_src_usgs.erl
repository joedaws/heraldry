%% USGS Water Data OGC API source: latest continuous readings per gauge.
%% Docs: https://api.waterdata.usgs.gov/docs/ogcapi
%% Never use the legacy waterservices.usgs.gov API (retired Q1 2027).
-module(hrld_src_usgs).
-behaviour(hrld_source).
-export([init/1, fetch/1, parse/2]).
-export([metric_for/1]).

-define(DEFAULT_BASE, "https://api.waterdata.usgs.gov/ogcapi/v1").

init(Config) ->
    {ok, #{base_url => maps:get(base_url, Config, ?DEFAULT_BASE),
           sites => maps:get(sites, Config, []),
           parameters => maps:get(parameters, Config, [<<"00060">>]),
           api_key => maps:get(api_key, Config, os:getenv("USGS_API_KEY", ""))}}.

%% One request per site; each returns that site's handful of time series.
fetch(#{sites := Sites} = State) ->
    fetch_sites(Sites, State, []).

fetch_sites([], State, Acc) ->
    {ok, lists:reverse(Acc), State};
fetch_sites([Site | Rest], State, Acc) ->
    case hrld_http:get(url(Site, State), headers(State)) of
        {ok, Body} -> fetch_sites(Rest, State, [Body | Acc]);
        {error, Reason} -> {error, {Site, Reason}, State}
    end.

url(Site, #{base_url := Base}) ->
    lists:flatten([Base, "/collections/latest-continuous/items?f=json&limit=100",
                   "&monitoring_location_id=", uri_string:quote(Site)]).

headers(#{api_key := ""}) -> [];
headers(#{api_key := Key}) -> [{"x-api-key", Key}].

parse(Payload, #{parameters := Params}) ->
    try hrld_json:decode(Payload) of
        #{<<"features">> := Features} when is_list(Features) ->
            {ok, lists:filtermap(fun(F) -> feature(F, Params) end, Features)};
        _ ->
            {error, no_features}
    catch
        error:Reason -> {error, {bad_json, Reason}}
    end.

feature(#{<<"properties">> := P}, Params) ->
    Code = maps:get(<<"parameter_code">>, P, undefined),
    case {lists:member(Code, Params), metric_for(Code), number(maps:get(<<"value">>, P, null))} of
        {true, Metric, {ok, Value}} when Metric =/= undefined ->
            {true, #{source => usgs,
                     subject => maps:get(<<"monitoring_location_id">>, P),
                     metric => Metric,
                     value => Value,
                     observed_at => maps:get(<<"time">>, P),
                     meta => #{unit => maps:get(<<"unit_of_measure">>, P, null),
                               approval => maps:get(<<"approval_status">>, P, null),
                               parameter_code => Code}}};
        _ ->
            false
    end;
feature(_, _) ->
    false.

metric_for(<<"00060">>) -> discharge_cfs;
metric_for(<<"00010">>) -> water_temp_c;
metric_for(<<"00065">>) -> gage_height_ft;
metric_for(_) -> undefined.

%% USGS sends values as strings in some collections, numbers in others.
number(V) when is_number(V) -> {ok, V * 1.0};
number(V) when is_binary(V) ->
    try {ok, binary_to_float(V)}
    catch error:badarg ->
        try {ok, binary_to_integer(V) * 1.0}
        catch error:badarg -> error
        end
    end;
number(_) -> error.
