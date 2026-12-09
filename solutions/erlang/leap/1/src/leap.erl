-module(leap).

-export([leap_year/1, test_version/0]).

-spec test_version() -> number().
test_version() ->
  1.

-spec leap_year(pos_integer()) -> boolean().
leap_year(Year) ->
  div_by(Year, 4) and not div_by(Year, 100) or div_by(Year, 400).

div_by(Dividend, Divisor) ->
  Dividend rem Divisor == 0.