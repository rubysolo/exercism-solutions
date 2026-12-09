module.exports = function Bob() {
  "use strict";

  var Message = function(input) {
    this.message = input;

    this.isShout = function() {
      return this.message === this.message.toUpperCase();
    };

    this.isQuestion = function() {
      return this.message.indexOf('?', this.message.length - 1) !== -1;
    };

    this.isSilent = function() {
      return this.message.toString() === "";
    };

    this.default = function() {
      return true;
    };
  };

  this.hey = function(input) {
    var message = new Message(input);

    var responses = [
      ['isSilent',    'Fine, be that way.'],
      ['isShout',     'Woah, chill out!'],
      ['isQuestion',  'Sure'],
      ['default',     'Whatever']
    ];

    for (var index = 0; index < responses.length; index++) {
      var item = responses[index],
          matcher = item[0],
          response = item[1];

      if (message[matcher]()) {
        return response;
      }
    }
  };
};