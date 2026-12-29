#include "cart.h"

Cart::Cart(const std::string &owner) : owner_(owner), total_(0) {}

void Cart::add(int price) {
    total_ += price; // BREAKPOINT 1
}

int Cart::total(int discount) const { return total_ - discount; }

const std::string &Cart::owner() const { return owner_; }
