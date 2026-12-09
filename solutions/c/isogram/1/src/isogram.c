#include <ctype.h>

int is_isogram(char *word) {
  char seen[256] = {0};
  int index = 0;

  for (index = 0; word[index] != '\0'; index++) {
    unsigned char c = tolower(word[index]);
    if (c >= 'a' && c <= 'z') {
      seen[c] += 1;
      if (seen[c] > 1) {
        return 0;
      }
    }
  }

  return 1;
}