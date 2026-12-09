module Leap exposing (..)


isLeapYear : Int -> Bool
isLeapYear year =
    let
        divisibleBy =
            (\n -> year % n == 0)
    in
        (divisibleBy 4) && (not (divisibleBy 100) || divisibleBy 400)