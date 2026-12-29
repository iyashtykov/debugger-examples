public class Crash {
    static int average(int[] numbers) {
        int count = numbers.length;
        int sum = 0;
        for (int number : numbers) {
            sum += number;
        }
        return sum / count;
    }

    public static void main(String[] args) {
        average(new int[] {4, 6});
        average(new int[] {});
    }
}
