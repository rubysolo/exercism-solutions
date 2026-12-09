Beer = function (beverage) {
  if (!(this instanceof Beer)) {
    return Object.create(Beer);
  }

  this.beverage = beverage;
};

(function () {
  Beer.verse = function(number) {
    return capitalize(stanza(number, this.beverage)) + " " +
             where() + ", " +
           stanza(number, this.beverage) + ".\n" + 
           action(number) + ", " +
           stanza(number - 1, this.beverage) + " " +
             where() + ".\n";
  };

  Beer.sing = function(startFrom, downTo) {
    var verseNumber, verses = [];

    if (typeof(downTo) === 'undefined') {
      downTo = 0;
    }

    for (verseNumber = startFrom; verseNumber >= downTo; verseNumber--) {
      verses.push(this.verse(verseNumber));
    }

    return verses.join("\n")
  };

  Beer.prototype = Beer;

  function where() {
    return "on the wall";
  }

  function stanza(number, beverage) {
    return number < 0 ?
           stanza(99) :
           count(number) + " " + bottles(number) + " of " + (beverage || "beer");
  }

  function count(number) {
    return number > 0 ? number.toString() : "no more";
  }

  function bottles(number) {
    var bottle = "bottle";
    if (number !== 1) { bottle = bottle + "s" }
    return bottle;
  }

  function action(number) {
    return number > 0 ?
           "Take " + it(number) + " down and pass it around" :
           "Go to the store and buy some more";
  }

  function it(number) {
    return number > 1 ? "one" : "it";
  }

  function capitalize(string) {
    return string.charAt(0).toUpperCase() + string.slice(1);
  }
})()