module DNA(toRNA) where

thymidine = 'T'
uracil    = 'U'

thymidineToUracil :: Char -> [Char]
thymidineToUracil nucleotide = if (thymidine == nucleotide) then [uracil] else [nucleotide]

toRNA :: String -> String
toRNA = concatMap thymidineToUracil