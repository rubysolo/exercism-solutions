var Year = function (input) {
    this.year = input;
};

Year.prototype.isLeap = function () {
    var d = function(num) {
        return this.year % num == 0;
    }.bind(this)

    return d(4) && (!d(100) || d(400));
};

module.exports = Year;