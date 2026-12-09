class Squares {
    var numbers: ClosedRange<Int>
    
    init(_ n: Int) {
        numbers = 1...n
    }
    
    private(set) lazy var squareOfSum = { () -> Int in
        let sum = numbers.reduce(0, { $0 + $1 })
        return sum * sum
    }()
    
    private(set) lazy var sumOfSquares = {
        return numbers.reduce(0, { $0 + $1 * $1 })
    }()
    
    var differenceOfSquares: Int {
        get {
            return squareOfSum - sumOfSquares
        }
    }
}
