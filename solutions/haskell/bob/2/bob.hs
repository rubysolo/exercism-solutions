module Bob(responseFor) where
import Data.Char (isLower, isSpace)

shouting :: String -> Bool
shouting statement = not (any isLower statement)

question :: String -> Bool
question statement = last statement == '?'

silence :: String -> Bool
silence statement = all isSpace statement

responseFor :: String -> String
responseFor statement
  | silence statement  = "Fine. Be that way."
  | shouting statement = "Woah, chill out!"
  | question statement = "Sure."
  | otherwise          = "Whatever."