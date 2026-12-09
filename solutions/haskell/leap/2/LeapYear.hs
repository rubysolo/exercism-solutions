module LeapYear where

  isLeapYear :: Int -> Bool
  isLeapYear year =
    divBy4 && (not divBy100 || divBy400)
    where divBy4   = divBy year 4
          divBy100 = divBy year 100
          divBy400 = divBy year 400

  divBy :: Int -> Int -> Bool
  divBy a b = (== 0) $ mod a b