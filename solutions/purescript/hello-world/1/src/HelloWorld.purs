module HelloWorld where

import Prelude
import Data.Maybe (Maybe(..))

helloWorld :: Maybe String -> String
helloWorld name =
  case name of
    Nothing -> greeting "World"
    Just n -> greeting n

greeting :: String -> String
greeting name = "Hello, " <> name <> "!"