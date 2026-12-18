%% Test notifier: forwards alerts to a pid.
-module(hrld_notify_pid).
-behaviour(hrld_notify).
-export([deliver/2]).

deliver(Alert, #{pid := Pid}) ->
    Pid ! {alert, Alert},
    ok.
