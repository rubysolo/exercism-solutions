module Pangram exposing (..)

import Char
import Set


charRange : Char -> Char -> List String
charRange from to =
    List.map (\c -> String.fromChar (Char.fromCode c)) <|
        List.range (Char.toCode from) (Char.toCode to)


isPangram : String -> Bool
isPangram input =
    let
        alphabet =
            charRange 'a' 'z'

        characters =
            input
                |> String.toLower
                |> String.split ""
                |> Set.fromList
    in
        List.all (\c -> Set.member c characters) alphabet