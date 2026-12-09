-module(rna_transcription).

-export([to_rna/1, test_version/0]).


to_rna(Strand) ->
    Rna = [complement(N) || N <- Strand],

    case lists:member(invalid, Rna) of
        true ->
            error;
        false ->
            Rna
    end.

complement($G) -> $C;
complement($C) -> $G;
complement($T) -> $A;
complement($A) -> $U;
complement(_) -> invalid.

test_version() -> 2.