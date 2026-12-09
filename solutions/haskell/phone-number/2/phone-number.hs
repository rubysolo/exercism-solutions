module Phone (areaCode, number, prettyPrint) where

import Data.Char (isDigit)
import Text.Regex.Posix ((=~))

defaultParts = ("000", "000", "0000")
phoneNumberPattern = "^1?(...)(...)(....)$"

areaCode :: String -> String
areaCode num = area_code
  where (area_code, _, _) = parts num

number :: String -> String
number num = area_code ++ prefix ++ subscriber
  where (area_code, prefix, subscriber) = parts num

prettyPrint :: String -> String
prettyPrint num = "(" ++ area_code ++ ") " ++ prefix ++ "-" ++ subscriber
  where (area_code, prefix, subscriber) = parts num

onlyDigits :: String -> String
onlyDigits = filter isDigit

parts :: String -> (String, String, String)
parts input
  | cleanNumber =~ phoneNumberPattern :: Bool = (area_code, prefix, subscriber)
  | otherwise = defaultParts
    where
      [[_, area_code, prefix, subscriber]] = cleanNumber =~ phoneNumberPattern :: [[String]]
      cleanNumber = onlyDigits input