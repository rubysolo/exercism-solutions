module.exports = function(strand) {
  this.nucleotides = strand.split('');

  this.hammingDistance = function(otherStrand) {
    var delta = 0,
        otherNucleotides = otherStrand.split('');

    for (var i=0; i<this.nucleotides.length; i++) {
      var base  = this.nucleotides[i],
          other = otherNucleotides[i];

      if (other && base !== other) {
        delta++;
      }
    }

    return delta;
  }
}