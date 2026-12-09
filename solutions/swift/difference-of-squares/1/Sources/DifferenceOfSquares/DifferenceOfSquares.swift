class Squares {
    var numbers: [Int]
    
    init(_ n: Int) {
        numbers = Array(1...n)
    }
    
    var squareOfSum: Int {
        get {
            let sum = numbers.reduce(0, { x, y in x + y })
            return sum * sum
        }
    }
    
    var sumOfSquares: Int {
        get {
            return numbers.map { $0 * $0 }
                          .reduce(0, { x, y in x + y })
        }
    }
    
    var differenceOfSquares: Int {
        get {
            return squareOfSum - sumOfSquares
        }
    }
}
