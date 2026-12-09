module RnaComplement
  TRANSLATION = {
    "C" => "G",
    "G" => "C",
    "T" => "A",
    "A" => "U",
  }

  def self.of_dna(strand)
    strand.split("")
          .map { |n| TRANSLATION.fetch(n) }
          .join()
  end
end