#pragma once
#include <string>

class Cart {
public:
    explicit Cart(const std::string &owner);
    void add(int price);
    int total(int discount) const;
    const std::string &owner() const;

private:
    std::string owner_;
    int total_;
};
