%% A source turns some external system (API, feed, web page) into
%% observations. Adding an alert vertical = writing one of these.
%%
%% Observation fields:
%%   source      - atom naming the source (usgs, tva, ...)
%%   subject     - binary id of the thing observed (a gauge, a dam, a permit office)
%%   metric      - atom (discharge_cfs, water_temp_c, schedule, new_item, ...)
%%   value       - number for numeric metrics; any term for others
%%   observed_at - ISO 8601 UTC binary, as the source reported it
%%   meta        - free-form extras (units, approval status, source URL)
-module(hrld_source).

-export_type([observation/0]).

-type observation() :: #{source := atom(),
                         subject := binary(),
                         metric := atom(),
                         value := term(),
                         observed_at := binary(),
                         meta := map()}.

-callback init(Config :: map()) -> {ok, State :: term()}.
%% Fetch raw payloads. Kept separate from parse so raw bytes can be stored,
%% hashed (skip unchanged), and replayed through a newer parser.
-callback fetch(State :: term()) ->
    {ok, Payloads :: [binary()], State :: term()} | {error, Reason :: term(), State :: term()}.
-callback parse(Payload :: binary(), State :: term()) ->
    {ok, [observation()]} | {error, Reason :: term()}.
