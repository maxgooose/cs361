# Exercise 6 - tailFib turned into a loop, and iterative fib
def tail_fib_recursive(n, a, b):
    # tailFib(n, a, b) = if n = 0 then a else tailFib(n-1, b, a+b)
    if n == 0:
        return a
    return tail_fib_recursive(n - 1, b, a + b)


def tail_fib(n, a, b):
    while n != 0:
        n, a, b = n - 1, b, a + b
    return a


def fib(n):
    a, b = 0, 1
    while n != 0:
        n, a, b = n - 1, b, a + b
    return a


if __name__ == "__main__":
    print("tail_fib(10, 0, 1) =", tail_fib(10, 0, 1))
    print("fib(10) =", fib(10))
    print("fib(46) =", fib(46))
    assert fib(46) == tail_fib_recursive(46, 0, 1) == 1836311903
