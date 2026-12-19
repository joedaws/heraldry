%% Notifier behaviour plus shared message formatting. One module per
%% channel: hrld_notify_log now; email, SMS (Twilio) and web push next.
-module(hrld_notify).
-export([format/1]).

-callback deliver(Alert :: hrld_rules:alert(), Opts :: map()) -> ok | {error, term()}.

-spec format(hrld_rules:alert()) -> binary().
format(#{kind := Kind, observation := Obs} = Alert) ->
    #{subject := Subject, metric := Metric, value := Value, observed_at := At} = Obs,
    What = case Kind of
               crossed_above -> io_lib:format("rose above ~s", [num(maps:get(threshold, Alert))]);
               crossed_below -> io_lib:format("fell below ~s", [num(maps:get(threshold, Alert))]);
               changed -> "changed";
               new_item -> "is new"
           end,
    iolist_to_binary(
      io_lib:format("~s ~s ~s: now ~s at ~s. Source data can change without notice.",
                    [Subject, label(Metric), What, num(Value), At])).

label(discharge_cfs) -> "flow (cfs)";
label(water_temp_c) -> "water temp (C)";
label(gage_height_ft) -> "gage height (ft)";
label(inspection) -> "inspection";
label(M) -> atom_to_list(M).

num(V) when is_float(V), V == trunc(V) -> integer_to_list(trunc(V));
num(V) when is_float(V) -> float_to_list(V, [{decimals, 1}, compact]);
num(V) when is_integer(V) -> integer_to_list(V);
num(V) when is_binary(V) -> V;
num(V) -> io_lib:format("~p", [V]).
