'use strict'

function totalPrice(prices, discount) {
  let total = 0
  for (const price of prices) {
    total += price // BREAKPOINT 1
  }
  return total - discount
}

function factorial(n) {
  if (n <= 1) {
    return 1 // BREAKPOINT 2
  }
  return n * factorial(n - 1)
}

function main() {
  const name = process.argv[2] || 'Ann'
  const discount = Number(process.argv[3] || 3)
  const prices = [5, 10, 20]
  const stock = { apple: 3, plum: 0 }
  const total = totalPrice(prices, discount)
  const fact = factorial(4)
  console.log(name + ': total ' + total + ', factorial ' + fact + ', kinds ' + Object.keys(stock).length)
}

main()
