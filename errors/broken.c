/* Does not compile on purpose: no ";" after the first line of main */
#include <stdio.h>

int main(void) {
    int total = 1
    printf("%d\n", total);
    return 0;
}
