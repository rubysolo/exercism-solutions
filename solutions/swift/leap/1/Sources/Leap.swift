struct Year {
  let year: Int

  init(calendarYear: Int) {
    self.year = calendarYear
  }

  var isLeapYear : Bool {
    get {
      return divisibleBy(dividend: year, divisor: 4) &&
            !divisibleBy(dividend: year, divisor: 100) ||
             divisibleBy(dividend: year, divisor: 400)
    }
  }

  internal func divisibleBy(dividend: Int, divisor: Int) -> Bool {
    return dividend % divisor == 0
  }
}