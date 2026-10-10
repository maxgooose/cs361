// Exercise 4 - recursive factorial with exceptions
public class Factorial {
    public static int fact(int n) {
        if (n < 0)
            throw new IllegalArgumentException("fact(" + n + "): not defined for negative numbers");
        if (n <= 1)
            return 1;
        // throws ArithmeticException("integer overflow") when the product does not fit in an int
        return Math.multiplyExact(n, fact(n - 1));
    }
}
