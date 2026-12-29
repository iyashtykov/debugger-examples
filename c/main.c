#include <stdio.h>
#include <stdlib.h>

struct item {
    const char *title;
    int price;
};

int total_price(struct item *items, int count, int discount) {
    int total = 0;
    for (int i = 0; i < count; i++) {
        total += items[i].price; // BREAKPOINT 1
    }
    return total - discount;
}

int factorial(int n) {
    if (n <= 1) {
        return 1; // BREAKPOINT 2
    }
    return n * factorial(n - 1);
}

int main(int argc, char *argv[]) {
    const char *name = argc > 1 ? argv[1] : "Ann";
    int discount = argc > 2 ? atoi(argv[2]) : 3;
    struct item items[] = {{"apple", 5}, {"plum", 10}, {"melon", 20}};
    int total = total_price(items, 3, discount);
    int fact = factorial(4);
    printf("%s: total %d, factorial %d\n", name, total, fact);
    return 0;
}
