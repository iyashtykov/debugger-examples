#include <cstdlib>
#include <iostream>
#include <string>
#include <vector>

int total_price(const std::vector<int> &prices, int discount) {
    int total = 0;
    for (int price : prices) {
        total += price; // BREAKPOINT 1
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
    std::string name = argc > 1 ? argv[1] : "Ann";
    int discount = argc > 2 ? std::atoi(argv[2]) : 3;
    std::vector<int> prices = {5, 10, 20};
    int total = total_price(prices, discount);
    int fact = factorial(4);
    std::cout << name << ": total " << total << ", factorial " << fact << std::endl;
    return 0;
}
