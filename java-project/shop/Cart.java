package shop;

public class Cart {
    private final String owner;
    private int total;

    public Cart(String owner) {
        this.owner = owner;
    }

    public void add(int price) {
        total += price; // BREAKPOINT 1
    }

    public int getTotal(int discount) {
        return total - discount;
    }

    public String getOwner() {
        return owner;
    }
}
