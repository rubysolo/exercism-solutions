-module(collatz_conjecture).

-export([steps/1, test_version/0]).


steps(1) ->
    0;
steps(N) when is_integer(N), N > 1, N rem 2 == 0 ->
    1 + steps(N div 2);
steps(N) when is_integer(N), N > 2 ->
    1 + steps(3 * N + 1);
steps(_) ->
    {error, "Only positive numbers are allowed"}.

test_version() -> 2.