export default class Year {
    constructor(year) {
        this.year = year;
    }

    isLeap() {
        let d = function(num) {
            return this.year % num == 0;
        }.bind(this)

        return d(4) && (!d(100) || d(400));
    }
}