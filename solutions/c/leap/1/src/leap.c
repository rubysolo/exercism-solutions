int divisible_by(int dividend, int divisor) {
    return dividend % divisor == 0;
}

int is_leap_year(int year) {
    return divisible_by(year,   4) && (
         ! divisible_by(year, 100) ||
           divisible_by(year, 400)
    );
}