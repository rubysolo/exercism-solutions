module DNA (count, nucleotideCounts) where

import qualified Data.Map as Map
import Data.List (union)

dnaNucleotides = ['A','T','C','G']
rnaNucleotides = ['A','U','C','G']
validNucleotides = dnaNucleotides `union` rnaNucleotides

count :: Char -> String -> Integer
count c "" = 0
count c (x:xs) = increment + count nucleotide xs
  where increment  = if c == x then 1 else 0
        nucleotide = if c `elem` validNucleotides
                     then c
                     else error("invalid nucleotide '" ++ [c] ++ "'")

nucleotideCounts :: String -> Map.Map Char Integer
nucleotideCounts strand = Map.fromList $ map doCount dnaNucleotides
  where doCount n = (n, count n strand)