# CS 361 - Programming Languages and Implementation

Hamza Harb, Pace University, Fall 2026

My homework for CS 361.

- [sml](sml): the SML code from the slides, with my tests
- [prolog](prolog): the Prolog code from the slides, with my tests
- [hw2](hw2): Homework 2 in Java and Python, and my written answers

The JAY scanner and parser was a team project. It is in [our team repo](https://github.com/AmyUguru/CS361-JAY).

## How to run

From the main folder:

    cd sml && ./run_tests.sh
    cd prolog && ./run_tests.sh
    cd hw2/java && javac *.java && java Main
    cd hw2/python && python3 fact.py

You need SML/NJ for the first one and SWI-Prolog for the second one. The other Python files run the same way.

## Testing

The tests use the calls and queries from the slides, plus my own cases like the empty list, 0 and 1. In the last run all 319 SML tests and 354 Prolog tests passed. The output is saved in `test_output` in both folders.

A few lines on the slides do not run as written. What I changed is listed in the README of [sml](sml/README.md) and [prolog](prolog/README.md).
