module LeapYear where

  isLeapYear :: Int -> Bool
  isLeapYear year = divBy4 year && (not (divBy100 year) || (divBy400 year))

  divBy :: Int -> Int -> Bool
  divBy a b = (== 0) $ mod a b

  divBy4 :: Int -> Bool
  divBy4   x = divBy x 4

  divBy100 :: Int -> Bool
  divBy100 x = divBy x 100

  divBy400 :: Int -> Bool
  divBy400 x = divBy x 400