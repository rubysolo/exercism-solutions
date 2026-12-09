#include "leap.h"

bool leap::is_leap_year(int year) {
  auto divBy = [year](int divisor) { return year % divisor == 0; };
  return divBy(4) && (!divBy(100) || divBy(400));
}