-module(rna_transcription).

-export([to_rna/1, test_version/0]).


to_rna(Strand) ->
    Rna = lists:filter(
        fun(E) -> E =/= invalid end,
        transcribe(Strand)
    ),

    case string:length(Rna) =:= string:length(Strand) of
        true ->
            Rna;
        false ->
            error
    end.

transcribe([]) -> [];
transcribe([H|T]) -> [transcribe(H) | transcribe(T)];
transcribe($G) -> $C;
transcribe($C) -> $G;
transcribe($T) -> $A;
transcribe($A) -> $U;
transcribe(_) -> invalid.

test_version() -> 2.