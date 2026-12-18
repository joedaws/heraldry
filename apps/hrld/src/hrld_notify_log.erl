-module(hrld_notify_log).
-behaviour(hrld_notify).
-export([deliver/2]).

deliver(Alert, _Opts) ->
    logger:notice("ALERT ~s", [hrld_notify:format(Alert)]),
    ok.
