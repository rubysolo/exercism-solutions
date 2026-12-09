module Beer (sing, verse) where

import Data.Char (toUpper)

whereAt = "on the wall"
ofWhat  = "of beer"

capitalize :: String -> String
capitalize [] = []
capitalize (x:xs) = toUpper x : xs

howMany :: Integer -> String
howMany(-1) = howMany 99
howMany 0 = "no more " ++ bottles 0
howMany n = show n ++ " " ++ bottles n

bottles :: Integer -> String
bottles 1 = "bottle"
bottles n = "bottles"

it :: Integer -> String
it 1 = "it"
it n = "one"

action :: Integer -> String
action 0 = "Go to the store and buy some more"
action n = "Take " ++ it n ++ " down and pass it around"

verse :: Integer -> String
verse n = unlines stanzas where
  next = n - 1
  stanzas = map unwords [[capitalize $ howMany n, ofWhat, whereAt ++ ",",
                          howMany n, ofWhat ++ "."],
                         [action n ++ ",",
                          howMany next, ofWhat,  whereAt ++ "."]]

sing :: Integer -> Integer -> String
sing from downTo = unlines $ map verse [from, from-1 .. downTo]