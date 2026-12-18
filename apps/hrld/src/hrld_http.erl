%% Minimal HTTPS GET over OTP httpc, honoring HTTPS_PROXY. Swap for gun or
%% hackney if connection pooling ever matters; at a few requests per
%% minute it does not.
-module(hrld_http).
-export([get/2]).

-spec get(string(), [{string(), string()}]) -> {ok, binary()} | {error, term()}.
get(Url, Headers) ->
    ok = ensure_started(),
    SslOpts = [{verify, verify_peer},
               {cacerts, public_key:cacerts_get()},
               {customize_hostname_check,
                [{match_fun, public_key:pkix_verify_hostname_match_fun(https)}]}],
    Req = {Url, [{"user-agent", "hrld/0.1"} | Headers]},
    case httpc:request(get, Req, [{timeout, 30000}, {ssl, SslOpts}],
                       [{body_format, binary}], hrld) of
        {ok, {{_, 200, _}, _RespHeaders, Body}} -> {ok, Body};
        {ok, {{_, Status, _}, _RespHeaders, Body}} -> {error, {http, Status, Body}};
        {error, Reason} -> {error, Reason}
    end.

ensure_started() ->
    case inets:start(httpc, [{profile, hrld}]) of
        {ok, _} -> set_proxy();
        {error, {already_started, _}} -> ok
    end.

set_proxy() ->
    case os:getenv("HTTPS_PROXY", os:getenv("https_proxy", "")) of
        "" -> ok;
        Proxy ->
            #{host := Host, port := Port} = uri_string:parse(Proxy),
            httpc:set_options([{https_proxy, {{Host, Port}, ["localhost"]}}], hrld)
    end.
