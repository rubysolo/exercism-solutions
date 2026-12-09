-module(bob).

-export([response/1, test_version/0]).


response(Utterance) ->
    U = string:trim(Utterance),
    Silent = silent(U),
    Yelling = yelling(U),
    Querying = querying(U),
    if
        Silent ->
            "Fine. Be that way!";
        Yelling ->
            "Whoa, chill out!";
        Querying ->
            "Sure.";
        true ->
            "Whatever."
    end.

test_version() -> 2.

silent(Utterance) ->
    string:is_empty(Utterance).

yelling(Utterance) ->
    (string:to_upper(Utterance) == Utterance) and has_letters(Utterance).

has_letters(Utterance) ->
    is_match(re:run(Utterance, "[A-Z]")).

is_match({match, _}) -> true;
is_match(nomatch) -> false.

querying("") -> false;
querying(Utterance) ->
    string:slice(Utterance, string:length(Utterance) - 1, 1) == "?".