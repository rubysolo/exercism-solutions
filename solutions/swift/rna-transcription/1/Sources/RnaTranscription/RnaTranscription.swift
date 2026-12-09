enum TranscriptionError: Error {
    case invalidNucleotide(message: String)
    
    var localizedDescription: String {
        switch self {
        case let .invalidNucleotide(message):
            return message
        }
    }
}

class Nucleotide {
    var strand: [String]
    
    var complements: [String: String] = [
        "G": "C",
        "C": "G",
        "T": "A",
        "A": "U",
    ]
    
    init(_ input: String) {
        self.strand = input.map { String($0) }
    }
    
    func complementOfDNA() throws -> String {
        return try strand.map { item in
            guard let complement = complements[item] else {
                throw TranscriptionError.invalidNucleotide(message: "\(item) is not a valid Nucleotide")
            }
            
            return complement
        }.joined(separator: "")
    }
}
