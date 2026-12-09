#include "leap.h"

bool leap::is_leap_year(int year) {
  return leap::divBy(year, 4) && (!leap::divBy(year, 100) || leap::divBy(year, 400));
}

bool leap::divBy(int dividend, int divisor) {
  return dividend % divisor == 0;
}