module Leap where

import Prelude

isLeapYear :: Int -> Boolean
isLeapYear n = 
  let
     divBy4   = (mod n 4) == 0
     divBy100 = (mod n 100) == 0
     divBy400 = (mod n 400) == 0
  in
    divBy4 && not divBy100 || divBy400