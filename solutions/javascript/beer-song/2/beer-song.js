Beer = {};

(function () {
  Beer.verse = function(number) {
    return capitalize(stanza(number)) + " " +
             where() + ", " +
           stanza(number) + ".\n" + 
           action(number) + ", " +
           stanza(number - 1) + " " +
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
  }

  function where() {
    return "on the wall";
  }

  function stanza(number) {
    return number < 0 ?
           stanza(99) :
           count(number) + " " + bottles(number) + " of beer";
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