module Raindrops exposing (..)


raindrops : Int -> String
raindrops n =
    let
        words =
            [ ( 3, "Pling" ), ( 5, "Plang" ), ( 7, "Plong" ) ]

        factorWords =
            List.map (\( f, w ) -> factorWord n f w) words
                |> List.foldr maybeAppend Nothing
    in
        Maybe.withDefault (toString n) factorWords


factorWord : Int -> Int -> String -> Maybe String
factorWord n d word =
    if n % d == 0 then
        Just word
    else
        Nothing


maybeAppend : Maybe String -> Maybe String -> Maybe String
maybeAppend l r =
    case ( l, r ) of
        ( Nothing, Nothing ) ->
            Nothing

        _ ->
            Just ((Maybe.withDefault "" l) ++ (Maybe.withDefault "" r))