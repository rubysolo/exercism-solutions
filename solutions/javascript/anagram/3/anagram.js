Anagram = function(word) {
  this.canonical = canonicalize(word);

  this.match = function(candidates) {
    var matches = [];
    for(var candidate, i=0; candidate = candidates[i]; i++) {
      if (this.canonical === canonicalize(candidate)) {
        matches.push(candidate);
      }
    }
    return matches;
  };

  function canonicalize(word) {
    return word.toLowerCase().split("").sort().join("");
  };
}