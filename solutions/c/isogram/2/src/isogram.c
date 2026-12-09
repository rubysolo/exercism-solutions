#include <ctype.h>

int is_isogram(char *word) {
  char seen[26] = {0};
  int index = 0;

  for (index = 0; word[index] != '\0'; ++index) {
    unsigned char c = tolower(word[index]);
    if (c >= 'a' && c <= 'z') {
      seen[c - 'a'] += 1;
      if (seen[c - 'a'] > 1) {
        return 0;
      }
    }
  }

  return 1;
}