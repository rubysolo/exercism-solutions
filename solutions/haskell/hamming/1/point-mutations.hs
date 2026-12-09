module DNA (hammingDistance) where

hammingDistance :: String -> String -> Int
hammingDistance from to = sum $ map fromEnum $ zipWith (/=) from to