function isLeapYear(year:number) {
    let divisbleBy = function(n:number) {
        return year % n == 0;
    }
    
    return divisbleBy(4) && (! divisbleBy(100) || divisbleBy(400));
}

export default isLeapYear