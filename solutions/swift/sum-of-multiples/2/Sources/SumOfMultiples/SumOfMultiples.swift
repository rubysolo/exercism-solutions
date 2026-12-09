class SumOfMultiples {
    static func toLimit(_ limit: Int, inMultiples: [Int]) -> Int {
        if (limit < 1) { return 0 }
        
        let multiples = inMultiples.filter { $0 > 0 }
                                   .flatMap { x -> [Int] in
            let seq = (1...).lazy
                            .map { $0 * x }
                            .prefix(while: { $0 < limit })

            return Array(seq)
        }
        
        return Array(Set(multiples)).reduce(0, +)
    }
}
