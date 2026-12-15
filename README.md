# cs361 - Programming Languages: Principles and Implementation

Hamza Harb - Pace University, Fall 2026 - Dr. Scharff

This repo has my individual work for CS 361: the Java and Python homework,
and all the SML and Prolog code from the course slides with the tests I ran
on it.

## What is in the repo

| Folder | Contents |
|--------|----------|
| [`hw2/`](hw2) | Homework 2, Java and recursion: Java code, Python versions of the same functions, and the written answers |
| [`sml/`](sml) | All the SML code from the SML slides, 319 tests, and the saved output of the runs |
| [`prolog/`](prolog) | All the Prolog code from the Prolog slides, 354 tests, and the saved output of the runs |

The scanner and parser for JAY were a team project and are in the team
repo: https://github.com/AmyUguru/CS361-JAY

## SML (`sml/`)

| File | Slides | Contents |
|------|--------|----------|
| `01_basics.sml` | 7, 13 to 16 | first function, expressions at the prompt, simple types, `val` |
| `02_functions.sml` | 17 to 20 | `double`, `max`, `factorial`, `gcd` |
| `03_tuples_lists.sml` | 22 to 36 | tuples, lists, `hd`, `tl`, `::`, `concat`, `length`, `doubleall`, `reverse`, equality types |
| `04_patterns.sml` | 38 to 40 | `reverse` and `fact` by patterns, `reverse1` |
| `05_higher_order.sml` | 41 to 44 | `apply`, `square`, `exp`, curried `exp1`, partial application |
| `06_datatypes.sml` | 46, 47 | datatype `Nat`, `plus`, `times`, `natint`, `intnat` |
| `07_binary_trees.sml` | 48 to 55 | datatype `BinaryTree`, `lookup`, the three traversals, subtrees, `label` and its exception |

Run everything (needs SML/NJ, I used version 2026.3):

    cd sml
    ./run_tests.sh

More details in [`sml/README.md`](sml/README.md).

## Prolog (`prolog/`)

| File | Slides | Contents |
|------|--------|----------|
| `01_logic_programs.pl` | 7, 10, 12, 20, 26 | Socrates, the resolution example, the propositional program |
| `02_royal_family.pl` | 21, 22, 27, 28 | the parent facts and the grandparent rule |
| `03_likes.pl` | 29 to 31 | the `likes` facts and queries |
| `04_functions_and_recursion.pl` | 32 to 37 | `f`, `g`, `speaks`, `talkswith`, `factorial`, `fib` |
| `05_lists.pl` | 38 to 40 | `member` and `append` |
| `06_cut.pl` | 41, 42 | the cut, bubble sort |

Run everything (needs SWI-Prolog, I used version 11.0.2):

    cd prolog
    ./run_tests.sh

More details in [`prolog/README.md`](prolog/README.md).

## How I tested

Each source file has a test file in `tests/` with the same number. A test
calls a function or runs a query and prints one line with what was called,
what came back, what was expected, and PASS or FAIL. Every query that is on
the slides is one of the tests, and I added edge cases like the empty list,
one element, 0 and 1.

`run_tests.sh` runs all of them and saves what SML or Prolog printed in
`test_output/`, so the output in the repo is the real output of a run. The
SML `load_*.txt` files also show the types SML infers for each function.

A few lines on the slides do not run as written (for example `exp1 x y-1`
in SML and the `append` / `append1` names in Prolog). I kept the slide
version in a comment, put the corrected version next to it, and listed
them in the README of each folder. The lines that are supposed to give an
error (like `1.2 = 1.2` in SML) are in the `errors/` folders with the error
message saved.

## Homework 2 (`hw2/`)

| Path | Contents |
|------|----------|
| `hw2/java` | Person/Comparable, factorial, Fibonacci, evaluation order, tail recursion to iteration |
| `hw2/python` | Python versions of the same functions |
| `hw2/CS361HW2 - Hamza Harb.docx` | Written answers |

Run the Java code: `cd hw2/java && javac *.java && java Main`

Run the Python code: `cd hw2/python && python fact.py && python fib.py && python evaluation_order.py && python tail_fib.py`
