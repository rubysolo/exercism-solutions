module DNA (count, nucleotideCounts) where

import qualified Data.Map as Map
import Data.List (union)

dnaNucleotides = ['A','T','C','G']
rnaNucleotides = ['A','U','C','G']
validNucleotides = dnaNucleotides `union` rnaNucleotides

count :: Char -> String -> Int
count c strand = length $ filter (== nucleotide) strand
  where nucleotide = if c `elem` validNucleotides
                     then c
                     else error ("invalid nucleotide " ++ show c)

nucleotideCounts :: String -> Map.Map Char Int
nucleotideCounts strand = Map.fromListWith (+) (map zero dnaNucleotides ++ map one strand)
  where zero n = (n, 0)
        one n  = (n, 1)