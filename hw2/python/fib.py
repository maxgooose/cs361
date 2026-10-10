# Exercise 4 - recursive Fibonacci (linear, with an accumulator helper)
def fib(n: int) -> int:
    if isinstance(n, bool) or not isinstance(n, int):
        raise TypeError(f"fib({n!r}): argument must be an int")
    if n < 0:
        raise ValueError(f"fib({n}): not defined for negative numbers")

    def helper(k, a, b):          # a = fib(i), b = fib(i + 1)
        if k == 0:
            return a
        if k == 1:
            return b
        return helper(k - 1, b, a + b)

    return helper(n, 0, 1)


if __name__ == "__main__":
    print("fib(10) =", fib(10))
    print("fib(46) =", fib(46))
    print("fib(100) =", fib(100))
    try:
        fib(-1)
    except ValueError as e:
        print("fib(-1):", e)
