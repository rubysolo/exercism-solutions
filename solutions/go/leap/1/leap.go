package leap

const testVersion = 2

// is the given year a leap year?
func IsLeapYear(year int) bool {
	fourthYear := divisibleBy(year, 4)
	century := divisibleBy(year, 100)
	fourthCentury := divisibleBy(year, 400)
	return fourthYear && !(century && !fourthCentury)
}

func divisibleBy(number int, divisor int) bool {
	return number % divisor == 0
}