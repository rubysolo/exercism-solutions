module Bob exposing (..)

import String
import Char exposing (isUpper)

type StatementType
   = General
   | Question
   | Shouting
   | Silence


hey : String -> String
hey heard =
    case statementType(heard) of
        General -> "Whatever."
        Question -> "Sure."
        Shouting -> "Whoa, chill out!"
        Silence -> "Fine. Be that way!"


statementType : String -> StatementType
statementType s =
    let
        t = String.trim(s)
        upper = String.toUpper(t)
        hasChar = String.any isUpper upper
    in
        if t == upper && hasChar then
            Shouting
        else if String.endsWith "?" t then
            Question
        else if String.isEmpty t then
            Silence
        else
            General