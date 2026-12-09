Anagram = function(word) {
  this.canonicalize = function(word) {
    return word.toLowerCase().split("").sort().join("");
  };

  this.canonical = this.canonicalize(word);

  this.match = function(candidates) {
    var matches = [];
    for(var candidate, i=0; candidate = candidates[i]; i++) {
      if (this.canonical == this.canonicalize(candidate))
        matches.push(candidate);
    }
    return matches;
  };
}