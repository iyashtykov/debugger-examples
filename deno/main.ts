interface Item {
  title: string;
  price: number;
}

function totalPrice(items: Item[], discount: number): number {
  let total = 0;
  for (const item of items) {
    total += item.price; // BREAKPOINT 1
  }
  return total - discount;
}

function factorial(n: number): number {
  if (n <= 1) {
    return 1; // BREAKPOINT 2
  }
  return n * factorial(n - 1);
}

const name: string = Deno.args[0] || "Ann";
const discount: number = Number(Deno.args[1] || 3);
const items: Item[] = [
  { title: "apple", price: 5 },
  { title: "plum", price: 10 },
  { title: "melon", price: 20 },
];
const total = totalPrice(items, discount);
const fact = factorial(4);
console.log(`${name}: total ${total}, factorial ${fact}`);
