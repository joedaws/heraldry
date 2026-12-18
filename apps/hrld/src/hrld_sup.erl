%% Top supervisor: the engine first, then one poller per configured source.
%% rest_for_one: if the engine restarts, pollers restart too and re-send
%% their latest observations, so the engine's in-memory history refills.
-module(hrld_sup).
-behaviour(supervisor).
-export([start_link/0, init/1]).

start_link() ->
    supervisor:start_link({local, ?MODULE}, ?MODULE, []).

init([]) ->
    Rules = application:get_env(hrld, rules, []),
    Notifiers = application:get_env(hrld, notifiers, #{log => hrld_notify_log}),
    Sources = application:get_env(hrld, sources, []),
    Engine = #{id => hrld_engine,
               start => {hrld_engine, start_link, [#{rules => Rules, notifiers => Notifiers}]}},
    Pollers = [#{id => {hrld_poller, maps:get(id, S)},
                 start => {hrld_poller, start_link, [S]}} || S <- Sources],
    {ok, {#{strategy => rest_for_one, intensity => 10, period => 60}, [Engine | Pollers]}}.
