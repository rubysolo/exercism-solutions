module Phone (areaCode, number, prettyPrint) where

import Text.Regex (subRegex, mkRegex)
import Text.Regex.Posix ((=~))

defaultParts = ["000", "000", "0000"]
phoneNumberPattern = "^1?(...)(...)(....)$"

areaCode :: String -> String
areaCode num = area_code
  where [area_code, _, _] = parts $ onlyDigits num

number :: String -> String
number num = area_code ++ prefix ++ subscriber
  where [area_code, prefix, subscriber] = parts $ onlyDigits num

prettyPrint :: String -> String
prettyPrint num = "(" ++ area_code ++ ") " ++ prefix ++ "-" ++ subscriber
  where [area_code, prefix, subscriber] = parts $ onlyDigits num

onlyDigits :: String -> String
onlyDigits input = subRegex (mkRegex "[^[:digit:]]") input ""

parts :: String -> [String]
parts cleanNumber
  | cleanNumber =~ phoneNumberPattern :: Bool = [area_code, prefix, subscriber]
  | otherwise = defaultParts
    where [[_, area_code, prefix, subscriber]] = cleanNumber =~ phoneNumberPattern :: [[String]]