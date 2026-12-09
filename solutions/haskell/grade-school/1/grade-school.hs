module School (School, add, empty, grade, sorted) where

import Data.List (sort)

type Student = String
type StudentList = [Student]
type Grade = Int
type School = [(Grade, StudentList)]

add :: Grade -> Student -> School -> School
add n student [] = [(n, [student])]
add n student (g:rest)
  | fst g == n = (n, sort $ student : (snd g)) : rest
  | otherwise  = g : add n student rest

empty = []

grade :: Grade -> School -> StudentList
grade n school =
  case (filter ((==n).fst) school) of
    (g:_) -> snd g
    _ -> empty

sorted :: School -> School
sorted school = sort school