public class Main {
    public static void main(String[] args) {
        // Exercise 2
        Person p1 = new Person("John", "Doe", 12);
        Person p2 = new Person("Jane", "Roe", 15);
        int cmp = p1.compareTo(p2);
        if (cmp < 0) System.out.println(p1.getFirstName() + " is younger");
        else if (cmp == 0) System.out.println("same age");
        else System.out.println(p1.getFirstName() + " is older");
        System.out.println("p1 instanceof Person: " + (p1 instanceof Person));

        // Exercise 3
        System.out.println("sum_for(10) = " + SumFor.sum_for(10));

        // Exercise 4
        System.out.println("fact(12) = " + Factorial.fact(12));
        try { Factorial.fact(100); }
        catch (ArithmeticException e) { System.out.println("fact(100): " + e); }
        System.out.println("fib(46) = " + Fibonacci.fib(46));
        try { Fibonacci.fib(100); }
        catch (ArithmeticException e) { System.out.println("fib(100): " + e); }

        // Exercise 5
        EvaluationOrder.test();

        // Exercise 6
        System.out.println("tailFib(10, 0, 1) = " + Fibonacci.tailFib(10, 0, 1));
        System.out.println("fibIterative(10) = " + Fibonacci.fibIterative(10));
        System.out.println("fibIterative(46) = " + Fibonacci.fibIterative(46));
    }
}
