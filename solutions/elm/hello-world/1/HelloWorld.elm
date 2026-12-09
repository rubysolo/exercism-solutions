module HelloWorld exposing (helloWorld)


helloWorld : Maybe String -> String
helloWorld name =
    case name of
        Just n -> greet n
        Nothing -> greet "World"

greet : String -> String
greet name = "Hello, " ++ name ++ "!"