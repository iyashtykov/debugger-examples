package shop;

public class App {
    public static void main(String[] args) {
        Cart cart = new Cart(args.length > 0 ? args[0] : "Ann");
        int discount = args.length > 1 ? Integer.parseInt(args[1]) : 3;
        int[] prices = {5, 10, 20};
        for (int price : prices) {
            cart.add(price);
        }
        System.out.println(cart.getOwner() + ": total " + cart.getTotal(discount)); // BREAKPOINT 2
    }
}
