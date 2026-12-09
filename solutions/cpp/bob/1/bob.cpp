#include "bob.h"
#include <boost/algorithm/string.hpp>
#include <string>
#include <regex>

using namespace std;

string bob::hey(string heard) {
  boost::trim(heard);

  if (isShout(heard))    { return "Whoa, chill out!"; }
  if (isQuestion(heard)) { return "Sure."; }
  if (isSilence(heard))  { return "Fine. Be that way!"; }
  return "Whatever.";
}

bool bob::isShout(string heard) {
  return std::regex_search(heard, std::regex("[A-Z]+")) &&
         boost::to_upper_copy<std::string>(heard) == heard;
}

bool bob::isQuestion(string heard) {
  return heard.back() == '?';
}

bool bob::isSilence(string heard) {
  return heard == "";
}