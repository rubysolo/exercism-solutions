module Leap where

import Prelude

isLeapYear :: Int -> Boolean
isLeapYear n = 
  let
     divBy m  = (n `mod` m) == 0
     divBy4   = divBy 4
     divBy100 = divBy 100
     divBy400 = divBy 400
  in
    divBy4 && not divBy100 || divBy400