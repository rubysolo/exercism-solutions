module HelloWorld

export
greet : Maybe String -> String
greet subject =
    let name =
        case subject of
            Nothing => "World"
            Just n  => n
    in
        "Hello, " ++ name ++ "!"