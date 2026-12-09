module School (School, add, empty, grade, sorted) where

import Data.List (sort)
import Data.Map (findWithDefault, fromList, toList, insertWith)

type Student     = String
type StudentList = [Student]
type Grade       = Int
type School      = [(Grade, StudentList)]

empty = []

add :: Grade -> Student -> School -> School
add n student school = toList (insertWith (++) n [student] (fromList school))

grade :: Grade -> School -> StudentList
grade n school = findWithDefault empty n (fromList school)

sorted :: School -> School
sorted school = sort (map sortStudents school)
  where sortStudents (g, students) = (g, sort students)