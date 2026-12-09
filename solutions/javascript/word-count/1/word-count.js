module.exports = function(input) {
  "use strict";

  function histogram(input) {
    var hist = {},
        matches = input.toLowerCase().match(/\w+/g);

    for (var idx = 0; idx < matches.length; idx++) {
      var word = matches[idx],
          count = hist[word] || 0;
      hist[word] = count + 1;
    }

    return hist;
  }

  this.count = histogram(input);
};