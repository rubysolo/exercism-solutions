module Leap

divisible : Int -> Int -> Bool
divisible dividend divisor =
    mod dividend divisor == 0

export 
isLeap : Int -> Bool
isLeap year =
    divisible year 4
    && not (divisible year 100)
    || divisible year 400