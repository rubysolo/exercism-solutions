module Anagram (anagramsFor) where

import Data.Char (toLower)
import Data.List (sort)

canonical :: String -> String
canonical w = sort (map toLower w)

isAnagram :: String -> String -> Bool
isAnagram key candidate = key == canonical candidate

anagramsFor :: String -> [String] -> [String]
anagramsFor baseWord candidates = [c | c <- candidates, isAnagram baseKey c] where
  baseKey = canonical baseWord