func RomanNumeral(_ number: Int) -> String {
    let encodings = [
        (1000, "M"),
        (900, "CM"),
        (500, "D"),
        (400, "CD"),
        (100, "C"),
        (90, "XC"),
        (50, "L"),
        (40, "XL"),
        (10, "X"),
        (9, "IX"),
        (5, "V"),
        (4, "IV"),
        (1, "I")
    ]
    
    for (value, numeral) in encodings {
        if number >= value {
            return numeral + RomanNumeral(number - value)
        }
    }
    
    return ""
}
