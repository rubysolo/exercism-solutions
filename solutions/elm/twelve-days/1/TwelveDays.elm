module TwelveDays exposing (recite)


recite : Int -> Int -> List String
recite start stop =
    List.range start stop
    |> List.map stanza

stanza : Int -> String
stanza day =
    let
        ord =
            ordinal day
        presents =
            List.range 1 day
            |> List.map present
            |> inject_conjunction
            |> List.reverse
            |> String.join ", "
    in
    "On the " ++ ord ++ " day of Christmas my true love gave to me, " ++ presents

inject_conjunction : List String -> List String
inject_conjunction presents =
    let
        head =
            List.head presents
            |> Maybe.withDefault "ERROR"
        tail =
            List.tail presents
            |> Maybe.withDefault []
        with_conjunction =
            if List.isEmpty tail then
                head
            else
                "and " ++ head
    in
    [with_conjunction] ++ tail


present : Int -> String
present day =
    let
        presents =
            [ "a Partridge in a Pear Tree."
            , "two Turtle Doves"
            , "three French Hens"
            , "four Calling Birds"
            , "five Gold Rings"
            , "six Geese-a-Laying"
            , "seven Swans-a-Swimming"
            , "eight Maids-a-Milking"
            , "nine Ladies Dancing"
            , "ten Lords-a-Leaping"
            , "eleven Pipers Piping"
            , "twelve Drummers Drumming"
            ]
    in
    getAt (day - 1) presents
    |> Maybe.withDefault "ERROR"

ordinal : Int -> String
ordinal number =
    let
        ordinals =
            [ "first"
            , "second"
            , "third"
            , "fourth"
            , "fifth"
            , "sixth"
            , "seventh"
            , "eighth"
            , "ninth"
            , "tenth"
            , "eleventh"
            , "twelfth"
            ]
    in
    getAt (number - 1) ordinals
    |> Maybe.withDefault "ERROR"

getAt : Int -> List a -> Maybe a
getAt index list =
    list
    |> List.drop index
    |> List.head
