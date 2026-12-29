#include "cart.h"
#include <cstdlib>
#include <iostream>

int main(int argc, char *argv[]) {
    Cart cart(argc > 1 ? argv[1] : "Ann");
    int discount = argc > 2 ? std::atoi(argv[2]) : 3;
    int prices[] = {5, 10, 20};
    for (int price : prices) {
        cart.add(price);
    }
    int total = cart.total(discount);
    std::cout << cart.owner() << ": total " << total << std::endl; // BREAKPOINT 2
    return 0;
}
