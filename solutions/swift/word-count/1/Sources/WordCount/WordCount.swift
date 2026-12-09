extension StringProtocol {
    var words: [SubSequence] {
        return split { !$0.isLetter && !$0.isNumber }
    }
}

class WordCount {
    var words = [String: Int]()
    
    init(words: String) {
        self.words =
            words.lowercased()
                 .words
                 .reduce(into: [:]) { counts, word in
                     counts[String(word), default: 0] += 1
                 }
    }
    
    func count() -> [String: Int] {
        return self.words
    }
}
