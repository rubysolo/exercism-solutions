module Phone (areaCode, number, prettyPrint) where

import Data.Char (isDigit)
import Text.Regex.Posix ((=~))

areaCode :: String -> String
areaCode num = area_code
  where (area_code, _, _) = parts num

number :: String -> String
number num = area_code ++ prefix ++ subscriber
  where (area_code, prefix, subscriber) = parts num

prettyPrint :: String -> String
prettyPrint num = "(" ++ area_code ++ ") " ++ prefix ++ "-" ++ subscriber
  where (area_code, prefix, subscriber) = parts num

parts :: String -> (String, String, String)
parts input = case filter isDigit input =~ "^1?(...)(...)(....)$" of
  [[_, area_code, prefix, subscriber]] -> (area_code, prefix, subscriber)
  _ -> ("000", "000", "0000")