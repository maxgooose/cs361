# Exercise 4 - recursive factorial with exceptions
def fact(n: int) -> int:
    if isinstance(n, bool) or not isinstance(n, int):
        raise TypeError(f"fact({n!r}): argument must be an int")
    if n < 0:
        raise ValueError(f"fact({n}): not defined for negative numbers")
    if n <= 1:
        return 1
    return n * fact(n - 1)


if __name__ == "__main__":
    print("fact(12) =", fact(12))
    print("fact(100) has", len(str(fact(100))), "digits")
    try:
        fact(-3)
    except ValueError as e:
        print("fact(-3):", e)
