module.exports = function(strand) {
  "use strict";
  var nucleotideIndex,
      nucleotide,
      dnaNucleotides = ['A','T','C','G'],
      rnaNucleotides = ['U'];

  this.strand = strand;

  function invalidNucleotide(nucleotide) {
    return dnaNucleotides.indexOf(nucleotide) === -1 &&
           rnaNucleotides.indexOf(nucleotide) === -1;
  }

  this.count = function(nucleotide) {
    if (invalidNucleotide(nucleotide)) {
      throw new Error("Invalid Nucleotide");
    }

    var currentNucleotide,
        matches = 0,
        strandIndex = this.strand.length;

    while(strandIndex--) {
      currentNucleotide = this.strand[strandIndex];
      if (currentNucleotide === nucleotide) {
        matches++;
      }
    }

    return matches;
  };

  this.nucleotideCounts = {};

  for (nucleotideIndex in dnaNucleotides) {
    nucleotide = dnaNucleotides[nucleotideIndex];
    this.nucleotideCounts[nucleotide] = this.count(nucleotide);
  }
};