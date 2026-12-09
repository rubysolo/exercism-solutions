module DNA(toRNA) where

transcribeThymidineToUracil :: Char -> Char
transcribeThymidineToUracil 'T' = 'U'
transcribeThymidineToUracil n   = n

toRNA :: String -> String
toRNA = map transcribeThymidineToUracil