%% JSON decode. Uses OTP 27's json module when present; otherwise a small
%% built-in decoder so the code runs on older OTP. Delete the fallback once
%% production pins OTP 27+.
%% Output: objects -> maps with binary keys, arrays -> lists, null -> null.
-module(hrld_json).
-export([decode/1]).

-spec decode(binary()) -> term().
decode(Bin) when is_binary(Bin) ->
    case erlang:function_exported(json, decode, 1) orelse
         (code:ensure_loaded(json) =:= {module, json}) of
        true -> json:decode(Bin);
        false -> fallback(Bin)
    end.

fallback(Bin) ->
    {Value, Rest} = value(ws(Bin)),
    case ws(Rest) of
        <<>> -> Value;
        _ -> error({trailing, Rest})
    end.

ws(<<C, R/binary>>) when C =:= $\s; C =:= $\t; C =:= $\n; C =:= $\r -> ws(R);
ws(B) -> B.

value(<<${, R/binary>>) -> object(ws(R), #{});
value(<<$[, R/binary>>) -> array(ws(R), []);
value(<<$", R/binary>>) -> string(R, <<>>);
value(<<"true", R/binary>>) -> {true, R};
value(<<"false", R/binary>>) -> {false, R};
value(<<"null", R/binary>>) -> {null, R};
value(B) -> number(B).

object(<<$}, R/binary>>, Acc) -> {Acc, R};
object(<<$", R/binary>>, Acc) ->
    {Key, R1} = string(R, <<>>),
    <<$:, R2/binary>> = ws(R1),
    {Val, R3} = value(ws(R2)),
    case ws(R3) of
        <<$,, R4/binary>> -> object(ws(R4), Acc#{Key => Val});
        <<$}, R4/binary>> -> {Acc#{Key => Val}, R4}
    end.

array(<<$], R/binary>>, []) -> {[], R};
array(B, Acc) ->
    {Val, R1} = value(B),
    case ws(R1) of
        <<$,, R2/binary>> -> array(ws(R2), [Val | Acc]);
        <<$], R2/binary>> -> {lists:reverse([Val | Acc]), R2}
    end.

string(<<$", R/binary>>, Acc) -> {Acc, R};
string(<<$\\, $u, H:4/binary, R/binary>>, Acc) ->
    Cp = binary_to_integer(H, 16),
    case {Cp >= 16#D800 andalso Cp =< 16#DBFF, R} of
        {true, <<$\\, $u, L:4/binary, R2/binary>>} ->
            Lo = binary_to_integer(L, 16),
            C = 16#10000 + ((Cp - 16#D800) bsl 10) + (Lo - 16#DC00),
            string(R2, <<Acc/binary, C/utf8>>);
        _ ->
            string(R, <<Acc/binary, Cp/utf8>>)
    end;
string(<<$\\, E, R/binary>>, Acc) ->
    C = case E of
            $n -> $\n; $t -> $\t; $r -> $\r; $b -> $\b; $f -> $\f;
            $/ -> $/; $\\ -> $\\; $" -> $"
        end,
    string(R, <<Acc/binary, C>>);
string(<<C, R/binary>>, Acc) -> string(R, <<Acc/binary, C>>).

number(B) ->
    {Num, R} = take_num(B, <<>>),
    Value = case binary:match(Num, [<<".">>, <<"e">>, <<"E">>]) of
                nomatch -> binary_to_integer(Num);
                _ -> float_of(Num)
            end,
    {Value, R}.

take_num(<<C, R/binary>>, Acc)
  when (C >= $0 andalso C =< $9); C =:= $-; C =:= $+; C =:= $.; C =:= $e; C =:= $E ->
    take_num(R, <<Acc/binary, C>>);
take_num(R, Acc) when Acc =/= <<>> -> {Acc, R}.

%% binary_to_float rejects "1e5" and "1.e5"; normalise to "1.0e5".
float_of(Num) ->
    case binary:match(Num, <<".">>) of
        nomatch ->
            [M, E] = re:split(Num, "[eE]", [{parts, 2}]),
            binary_to_float(<<M/binary, ".0e", E/binary>>);
        _ ->
            binary_to_float(Num)
    end.
