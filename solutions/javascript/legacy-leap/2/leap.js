var Year = function (input) {
    this.year = input;
};

Year.prototype.divisibleBy = function(num) {
    return this.year % num == 0;
};

Year.prototype.isLeap = function () {
    return this.divisibleBy(4) &&
         ! this.divisibleBy(100) ||
           this.divisibleBy(400);
};

module.exports = Year;