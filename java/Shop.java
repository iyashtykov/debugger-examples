import java.util.HashMap;
import java.util.Map;

// Works on Java 8 and newer
public class Shop {
    static int totalPrice(int[] prices, int discount) {
        int total = 0;
        for (int price : prices) {
            total += price; // BREAKPOINT 1
        }
        return total - discount;
    }

    static int factorial(int n) {
        if (n <= 1) {
            return 1; // BREAKPOINT 2
        }
        return n * factorial(n - 1);
    }

    public static void main(String[] args) {
        String name = args.length > 0 ? args[0] : "Ann";
        int discount = args.length > 1 ? Integer.parseInt(args[1]) : 3;
        int[] prices = {5, 10, 20};
        Map<String, Integer> stock = new HashMap<String, Integer>();
        stock.put("apple", 3);
        stock.put("plum", 0);
        int total = totalPrice(prices, discount);
        int fact = factorial(4);
        System.out.println(name + ": total " + total + ", factorial " + fact + ", kinds " + stock.size());
    }
}
