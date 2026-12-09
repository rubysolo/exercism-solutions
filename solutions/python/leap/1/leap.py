def is_leap_year(year):
    def divisible(num):
        return year % num == 0
    
    return divisible(4) and (not divisible(100) or divisible(400))