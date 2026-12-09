module Raindrops exposing (..)


raindrops : Int -> String
raindrops n =
    let
        words =
            [ ( 3, "Pling" ), ( 5, "Plang" ), ( 7, "Plong" ) ]

        factorWords =
            List.map (\( f, w ) -> factorWord n f w) words
                |> List.filterMap identity
    in
        case List.length factorWords of
            0 ->
                toString n

            _ ->
                String.join "" factorWords


factorWord : Int -> Int -> String -> Maybe String
factorWord n d word =
    if n % d == 0 then
        Just word
    else
        Nothing