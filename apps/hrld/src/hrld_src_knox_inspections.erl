%% City of Knoxville Daily Inspections List (one PDF, one day, whole city).
%% Page: https://permits.knoxvilletn.gov/Inspections ("Check Today's Inspections").
%% See docs/permits/data-access.md for the columns and codes.
%%
%% One observation per inspection row:
%%   subject = <<"IRC-NEW-26-0269/960">> (permit + inspection code), so a
%%             new_item rule fires once per permit stage even when the
%%             inspection is rescheduled onto later days.
%%   metric  = inspection
%%   value   = status as printed (<<"Scheduled">>, <<"Passed">>, ...)
%%
%% The PDF has no contractor or value; enrich from City Record Search.
%% Needs pdftotext (poppler-utils) on the PATH.
-module(hrld_src_knox_inspections).
-behaviour(hrld_source).
-export([init/1, fetch/1, parse/2]).
-export([parse_text/1]).

-define(DEFAULT_URL,
        "https://permits.knoxvilletn.gov/files/assets/building/daily-inspections/daily-inspections-list.pdf").

%% Permit, permit type, address (to the ZIP), code, inspection name,
%% inspector login, status. Runs on whitespace-collapsed `pdftotext -raw`
%% output, where long cells wrap onto several lines.
-define(ROW_RE,
        "(I[BR]C-[A-Z]{3}-\\d{2}-) ?(\\d{4}) (I[BR]C .+? Permit) (.+?, TN (\\d{5})) "
        "(\\d{3})-(.+?) ([A-Z][A-Z0-9]+) "
        "(Scheduled|Passed|Cancelled|Failed|Partial Pass|Pending|Rescheduled|Not Ready|Approved)"
        "(?= I[BR]C-|$)").

init(Config) ->
    {ok, #{url => maps:get(url, Config, ?DEFAULT_URL)}}.

fetch(#{url := Url} = State) ->
    case hrld_http:get(Url, []) of
        {ok, Pdf} -> {ok, [Pdf], State};
        {error, Reason} -> {error, Reason, State}
    end.

parse(Pdf, _State) ->
    case pdf_to_text(Pdf) of
        {ok, Text} -> parse_text(Text);
        {error, _} = E -> E
    end.

-spec parse_text(binary()) -> {ok, [hrld_source:observation()]} | {error, term()}.
parse_text(Text) ->
    case re:run(Text, "Scheduled Date = (\\d{1,2})/(\\d{1,2})/(\\d{4})",
                [{capture, all_but_first, list}]) of
        {match, [M, D, Y]} ->
            Date = iolist_to_binary(io_lib:format("~s-~2..0B-~2..0B",
                                                  [Y, list_to_integer(M), list_to_integer(D)])),
            {ok, rows(body(Text), Date)};
        nomatch ->
            {error, no_scheduled_date}
    end.

%% Skip the header block; collapse all whitespace so wrapped cells rejoin.
body(Text) ->
    Rest = case binary:split(Text, <<"Inspector Like">>) of
               [_, After] -> After;
               [All] -> All
           end,
    string:trim(re:replace(Rest, "\\s+", " ", [global, {return, binary}])).

rows(Body, Date) ->
    case re:run(Body, ?ROW_RE, [global, {capture, all_but_first, binary}]) of
        {match, Rows} -> [obs(R, Date) || R <- Rows];
        nomatch -> []
    end.

obs([Prefix, Num, Type, Address, Zip, Code, Name, Inspector, Status], Date) ->
    Permit = <<Prefix/binary, Num/binary>>,
    #{source => knox_inspections,
      subject => <<Permit/binary, "/", Code/binary>>,
      metric => inspection,
      value => Status,
      observed_at => <<Date/binary, "T00:00:00Z">>,
      meta => #{permit => Permit,
                permit_kind => binary:part(Prefix, 0, 7),  %% <<"IRC-NEW">>
                permit_type => Type,
                address => Address,
                zip => Zip,
                code => Code,
                inspection => Name,
                inspector => Inspector,
                scheduled_date => Date}}.

%% pdftotext reads the PDF from a temp file and writes text to stdout.
pdf_to_text(Pdf) ->
    case os:find_executable("pdftotext") of
        false ->
            {error, pdftotext_not_found};
        Exe ->
            Tmp = filename:join(tmp_dir(), "hrld_knox_" ++ integer_to_list(erlang:unique_integer([positive])) ++ ".pdf"),
            ok = file:write_file(Tmp, Pdf),
            try run(Exe, ["-q", "-raw", "-enc", "UTF-8", Tmp, "-"])
            after _ = file:delete(Tmp)
            end
    end.

run(Exe, Args) ->
    Port = open_port({spawn_executable, Exe},
                     [{args, Args}, binary, exit_status]),
    collect(Port, []).

collect(Port, Acc) ->
    receive
        {Port, {data, Data}} -> collect(Port, [Acc, Data]);
        {Port, {exit_status, 0}} -> {ok, iolist_to_binary(Acc)};
        {Port, {exit_status, N}} -> {error, {pdftotext, N, iolist_to_binary(Acc)}}
    after 60000 ->
            catch port_close(Port),
            {error, pdftotext_timeout}
    end.

tmp_dir() ->
    case os:getenv("TMPDIR") of
        false -> "/tmp";
        "" -> "/tmp";
        Dir -> Dir
    end.
