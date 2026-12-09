#include <string>

class bob {
  public:
    static std::string hey(std::string heard);
  private:
    static bool isQuestion(std::string heard);
    static bool isShout(std::string heard);
    static bool isSilence(std::string heard);
};