# cs361 - Programming Languages: Principles and Implementation

Hamza Harb - Pace University, Fall 2026

My individual work for CS 361.

| Folder | Contents |
|--------|----------|
| [`sml/`](sml) | The SML code from the slides, with tests and the output of the runs |
| [`prolog/`](prolog) | The Prolog code from the slides, with tests and the output of the runs |
| [`hw2/`](hw2) | Homework 2 (Java and recursion): Java code, Python versions, written answers |

The JAY scanner and parser were a team project and are in the team repo:
https://github.com/AmyUguru/CS361-JAY

## SML and Prolog

Each folder has the code in slide order (the slide number is in a comment
above each piece), a `tests/` folder with one test file per source file,
and `test_output/` with what SML or Prolog printed when I ran them.

    cd sml && ./run_tests.sh        (needs SML/NJ)
    cd prolog && ./run_tests.sh     (needs SWI-Prolog)

A test prints one line: what was called, what came back, what was expected,
and PASS or FAIL. I tested every call and query that is on the slides and
added cases like the empty list, one element, 0 and 1.

A few lines on the slides do not run as written. I kept the slide version
in a comment with the fixed one under it, and listed them in the README of
each folder.

## Homework 2

Java: `cd hw2/java && javac *.java && java Main`

Python: `cd hw2/python && python fact.py && python fib.py && python evaluation_order.py && python tail_fib.py`
