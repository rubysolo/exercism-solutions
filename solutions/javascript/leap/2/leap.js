export default class Year {
    constructor(year) {
        this.year = year;
    }

    isLeap() {
        let d = (num) => this.year % num == 0;

        return d(4) && (!d(100) || d(400));
    }
}