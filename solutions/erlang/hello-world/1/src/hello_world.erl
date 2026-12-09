-module(hello_world).

-export([greet/0, greet/1, test_version/0]).

test_version() ->
  1.

greet() ->
  greet("World").

greet(Name) ->
  "Hello, " ++ Name ++ "!".