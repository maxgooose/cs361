// Exercise 4 - recursive Fibonacci (linear, with an accumulator helper)
// Exercise 6 - tailFib turned into a loop, and iterative fib
public class Fibonacci {
    public static int fib(int n) {
        if (n < 0)
            throw new IllegalArgumentException("fib(" + n + "): not defined for negative numbers");
        return fibHelper(n, 0, 1);
    }

    // a = fib(k), b = fib(k + 1)
    private static int fibHelper(int n, int a, int b) {
        if (n == 0) return a;
        if (n == 1) return b;
        return fibHelper(n - 1, b, Math.addExact(a, b));
    }

    // tailFib(n, a, b) = if n = 0 then a else tailFib(n-1, b, a+b)
    public static int tailFibRecursive(int n, int a, int b) {
        if (n == 0) return a;
        return tailFibRecursive(n - 1, b, a + b);
    }

    // tailFib converted to a loop with the algorithm seen in class
    public static int tailFib(int n, int a, int b) {
        while (n != 0) {              // "if n = 0 then a" -> loop condition
            int newA = b;             // tail call tailFib(n-1, b, a+b)
            int newB = a + b;         // becomes (n, a, b) <- (n-1, b, a+b)
            n = n - 1;
            a = newA;
            b = newB;
        }
        return a;                     // base case
    }

    // iterative Fibonacci: fib(n) = tailFib(n, 0, 1)
    public static int fibIterative(int n) {
        int a = 0, b = 1;             // a = fib(0), b = fib(1)
        while (n != 0) {
            int t = a + b;
            a = b;
            b = t;
            n--;
        }
        return a;
    }
}
