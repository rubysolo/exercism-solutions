package leap

const testVersion = 2

func IsLeapYear(year int) bool {
	return divBy(year, 4) && !divBy(year, 100) || divBy(year, 400)
}

func divBy(number, divisor int) bool {
	return number%divisor == 0
}