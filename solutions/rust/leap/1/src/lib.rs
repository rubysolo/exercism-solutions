pub fn is_leap_year(year: i32) -> bool {
    let divisble_by = |num| {
        return year % num == 0;
    };
    
    divisble_by(4) && ! divisble_by(100) || divisble_by(400)
}