module Beer (sing, verse) where

import Data.Char (toUpper)

whereAt = "on the wall"
ofWhat  = "of beer"

capitalize :: String -> String
capitalize [] = []
capitalize (x:xs) = toUpper x : xs

howMany :: Integer -> String
howMany(-1) = "99 bottles"
howMany 0 = "no more bottles"
howMany n = show(n) ++ " " ++ bottles(n)

bottles :: Integer -> String
bottles 1 = "bottle"
bottles n = "bottles"

action :: Integer -> String
action 0 = "Go to the store and buy some more"
action 1 = "Take it down and pass it around"
action n = "Take one down and pass it around"

verse :: Integer -> String
verse n = capitalize(howMany(n)) ++ " " ++ ofWhat ++ " " ++  whereAt ++ ", " ++
          howMany(n) ++ " " ++ ofWhat ++ ".\n" ++
          action(n) ++ ", " ++
          howMany(n - 1) ++ " " ++ ofWhat ++ " " ++  whereAt ++ ".\n"

sing :: Integer -> Integer -> String
sing from downTo = unlines(map verse [from,(from-1)..downTo])