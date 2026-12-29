# Works on Python 2.7 and on every Python 3
from __future__ import print_function
import sys


def total_price(prices, discount):
    total = 0
    for price in prices:
        total += price  # BREAKPOINT 1
    return total - discount


def factorial(n):
    if n <= 1:
        return 1  # BREAKPOINT 2
    return n * factorial(n - 1)


def main():
    name = sys.argv[1] if len(sys.argv) > 1 else "Ann"
    discount = int(sys.argv[2]) if len(sys.argv) > 2 else 3
    prices = [5, 10, 20]
    stock = {"apple": 3, "plum": 0}
    total = total_price(prices, discount)
    fact = factorial(4)
    print("%s: total %d, factorial %d, kinds %d" % (name, total, fact, len(stock)))


main()
