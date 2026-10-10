// Exercise 5 - does Java use innermost or outermost evaluation?
public class EvaluationOrder {
    static int first(int x, int y) {
        return x;           // y is never used
    }

    static int boom() {
        throw new RuntimeException("argument WAS evaluated");
    }

    // innermost: boom() runs first -> RuntimeException
    // outermost: boom() would never run -> prints 1
    public static void test() {
        try {
            System.out.println(first(1, boom()));
            System.out.println("outermost (lazy) evaluation");
        } catch (RuntimeException e) {
            System.out.println("innermost (eager) evaluation: " + e.getMessage());
        }
    }
}
