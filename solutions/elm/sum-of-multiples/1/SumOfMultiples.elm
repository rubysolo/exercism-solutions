module SumOfMultiples exposing (sumOfMultiples)

import Set

multiplesOf : Int -> Int -> List Int
multiplesOf n lessThan =
    (toFloat lessThan / toFloat n)
    |> ceiling
    |> (\x -> x - 1)
    |> List.range 1 
    |> List.map (\x -> x * n)


sumOfMultiples : List Int -> Int -> Int
sumOfMultiples multiples limit =
    List.map (\n -> multiplesOf n limit) multiples
    |> List.concat
    |> Set.fromList
    |> Set.toList
    |> List.foldr (+) 0