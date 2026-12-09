module WordCount (wordCount) where

import Data.Char (isAlphaNum, isSpace, toLower)
import qualified Data.Map as M

baseCount :: String -> (String, Integer)
baseCount s = (s, 1)

baseCounts :: String -> [(String, Integer)]
baseCounts s = map baseCount (words s)

isSentenceChar :: Char -> Bool
isSentenceChar c
  | isAlphaNum c = True
  | isSpace c    = True
  | otherwise    = False

wordCount :: String -> M.Map String Integer
wordCount s = M.fromListWith (+) $ baseCounts $ filter isSentenceChar $ map toLower s