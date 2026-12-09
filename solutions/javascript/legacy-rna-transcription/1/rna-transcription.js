module.exports = function(strand) {
  "use strict";

  var uracil = 'U',
      thymidine = 'T';

  this.strand = strand;

  this.toRNA = function() {
    return this.strand.replace(new RegExp(thymidine, "g"), uracil);
  };
};