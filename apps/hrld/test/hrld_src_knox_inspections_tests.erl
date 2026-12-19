-module(hrld_src_knox_inspections_tests).
-include_lib("eunit/include/eunit.hrl").

%% A real 2026-09-25 list (pdftotext -raw) with addresses and inspector
%% logins replaced by fake ones.
fixture() ->
    Dir = filename:dirname(code:which(?MODULE)),
    Name = "knox_daily_inspections.txt",
    Candidates = [filename:join([Dir, "fixtures", Name]),
                  filename:join([Dir, "..", "test", "fixtures", Name]),
                  "apps/hrld/test/fixtures/" ++ Name,
                  "test/fixtures/" ++ Name],
    [Path | _] = [P || P <- Candidates, filelib:is_file(P)],
    {ok, Bin} = file:read_file(Path),
    Bin.

parse() ->
    {ok, Obs} = hrld_src_knox_inspections:parse_text(fixture()),
    Obs.

parses_every_row_test() ->
    ?assertEqual(125, length(parse())).

first_row_test() ->
    [First | _] = parse(),
    ?assertMatch(#{source := knox_inspections,
                   subject := <<"IRC-PLU-26-1080/242">>,
                   metric := inspection,
                   value := <<"Scheduled">>,
                   observed_at := <<"2026-09-25T00:00:00Z">>,
                   meta := #{permit := <<"IRC-PLU-26-1080">>,
                             permit_kind := <<"IRC-PLU">>,
                             permit_type := <<"IRC Plumbing Permit">>,
                             address := <<"156 ELM TEST LN, KNOXVILLE, TN 37909">>,
                             zip := <<"37909">>,
                             code := <<"242">>,
                             inspection := <<"Shower Pan Inspection">>,
                             inspector := <<"INSP01">>}}, First).

wrapped_cells_rejoin_test() ->
    %% Record number, permit type and address all wrap in the PDF.
    [O] = [O || O = #{subject := <<"IRC-NEW-25-0501/245">>} <- parse()],
    ?assertMatch(#{meta := #{permit_type := <<"IRC New Construction Permit">>,
                             address := <<"139 MAPLE TEST RD, KNOXVILLE, TN 37920">>,
                             inspection := <<"Rough Framing">>}}, O).

new_house_finals_test() ->
    Finals = [O || O = #{meta := #{permit_kind := <<"IRC-NEW">>, code := <<"960">>}} <- parse()],
    ?assertEqual(6, length(Finals)),
    ?assertEqual(5, length(lists:usort([S || #{subject := S} <- Finals]))),
    ?assertEqual([<<"Building or Sign Final Inspection (required)">>],
                 lists:usort([I || #{meta := #{inspection := I}} <- Finals])).

statuses_test() ->
    Statuses = [V || #{value := V} <- parse()],
    ?assertEqual(110, length([x || <<"Scheduled">> <- Statuses])),
    ?assertEqual(14, length([x || <<"Cancelled">> <- Statuses])),
    ?assertEqual(1, length([x || <<"Passed">> <- Statuses])).

no_date_is_an_error_test() ->
    ?assertEqual({error, no_scheduled_date},
                 hrld_src_knox_inspections:parse_text(<<"not the list">>)).

empty_list_test() ->
    ?assertEqual({ok, []}, hrld_src_knox_inspections:parse_text(
                             <<"Scheduled Date = 12/19/2026\nInspector Like\n">>)).

not_a_pdf_test() ->
    case os:find_executable("pdftotext") of
        false -> ok;
        _ -> ?assertMatch({error, {pdftotext, _, _}},
                          hrld_src_knox_inspections:parse(<<"not a pdf">>, #{}))
    end.
