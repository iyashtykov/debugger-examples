#include <iostream>
#include <string>

int main() {
    std::string name;
    int age = 0;
    std::cout << "Name and age: " << std::flush;
    std::cin >> name >> age;
    int next = age + 1;
    std::cout << name << " will be " << next << std::endl; // BREAKPOINT 1
    return 0;
}
