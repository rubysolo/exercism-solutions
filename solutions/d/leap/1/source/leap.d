unittest {
  assert(!is_leap(2015));
  assert(is_leap(2016));
  assert(!is_leap(2100));
  assert(is_leap(2000));
}

bool is_leap(int year) {
  bool divisible(int number) {
    return year % number == 0;
  }
  return divisible(4) && (!divisible(100) || divisible(400));
}