#include <stdio.h>

int length(const char *text) {
    int count = 0;
    while (text[count] != '\0') {
        count++;
    }
    return count;
}

int main(void) {
    const char *missing = NULL;
    printf("%d\n", length("plum"));
    printf("%d\n", length(missing));
    return 0;
}
