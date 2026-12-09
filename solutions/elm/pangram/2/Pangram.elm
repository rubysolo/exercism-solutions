module Pangram exposing (..)

import Set exposing (Set)


letters : Set String
letters =
    Set.fromList ["a","b","c","d","e","f","g","h","i","j","k","l","m","n","o","p","q","r","s","t","u","v","w","x","y","z"]


isPangram : String -> Bool
isPangram input =
    let
        lettersInInput =
            input
            |> String.toLower
            |> String.split ""
            |> Set.fromList
            |> Set.intersect letters
    in
        lettersInInput == letters