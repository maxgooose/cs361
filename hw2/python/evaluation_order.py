# Exercise 5 - does Python use innermost or outermost evaluation?
def first(x, y):
    return x            # y is never used


def boom():
    raise RuntimeError("argument WAS evaluated")


if __name__ == "__main__":
    # innermost: boom() is evaluated first -> RuntimeError
    # outermost: boom() would never be evaluated -> prints 1
    try:
        print(first(1, boom()))
        print("outermost (lazy) evaluation")
    except RuntimeError as e:
        print("innermost (eager) evaluation:", e)
