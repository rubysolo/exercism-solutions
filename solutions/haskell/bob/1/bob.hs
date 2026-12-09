module Bob(responseFor) where
import Data.Char

shouting :: String -> Bool
shouting statement = map toUpper statement == statement

question :: String -> Bool
question statement = last statement == '?'

silence :: String -> Bool
silence statement = trim statement == ""

responseFor :: String -> String
responseFor statement
  | silence(statement) = "Fine. Be that way."
  | shouting(statement) = "Woah, chill out!"
  | question(statement) = "Sure."
  | otherwise = "Whatever."

trim :: String -> String
trim = trimEnd . trimEnd
   where trimEnd = reverse . dropWhile isSpace