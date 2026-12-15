# Prolog code from the slides

All the Prolog code of the Prolog slides (the 42-slide deck), run with
SWI-Prolog, with tests and the saved output of the runs. Slide numbers
are the page numbers of the slides PDF.

## Files

| File | Slides | Contents |
|------|--------|----------|
| `01_logic_programs.pl` | 7, 10, 12, 20, 26 | Socrates (`man`, `mortal`), the resolution example (`p`, `g`), the propositional program `e`, `f`, `b`, `c`, `a` |
| `02_royal_family.pl` | 21, 22, 27, 28 | the royal family: parent `p`, grandparent `g` |
| `03_likes.pl` | 29 to 31 | the `likes.pl` example |
| `04_functions_and_recursion.pl` | 32 to 37 | `f`, `g`, `speaks`, `talkswith`, `factorial`, `fib` |
| `05_lists.pl` | 38 to 40 | `my_member`, `append1` |
| `06_cut.pl` | 41, 42 | `f` with the cut, `bsort` |
| `errors/` | 40, 41 | the slide code that does not work as written, one small file each |
| `tests/check.pl` | | the helpers that print one line per test |
| `tests/test_NN_*.pl` | | the tests for the source file with the same number |
| `tests/trace_*.pl` | 35, 42 | the two traces of the slides |
| `test_output/` | | the saved output of the last run |
| `run_tests.sh` | | runs everything again and rewrites `test_output/` |

Each piece of code has the slide number in a comment above it. The code
is copied as it is on the slides (same names, same line breaks), except
for the changes listed at the end. The slides reuse the names `f`, `g`
and `p` for different examples, so each source file is loaded on its
own.

Slides 23, 32 and 38 have no clauses, only queries on built-ins
(unification, `is`, comparisons, type checks, lists). They are in the
test files.

## How to run

SWI-Prolog is needed (`swipl`). I used SWI-Prolog 11.0.2.

    cd prolog
    ./run_tests.sh

One file at a time:

    swipl 03_likes.pl
    swipl -q -g halt tests/test_03_likes.pl

The first line opens the prompt with the file loaded (then for example
`likes(mary,X).`). The second one runs the tests of that file.

## Proof of testing

`test_output/` is written by `run_tests.sh`, nothing in it is typed by hand.

- `test_NN_*.txt`: the tests. One line per test:
  `PASS | the query | got ... | expected ...`
- `trace_*.txt`: what `trace(factorial/2)` and `trace(bsort/2)` print
  for the queries of slides 35 and 42. The numbers in brackets and the
  times change at each run.
- `error_*.txt`: what SWI-Prolog answers for each file of `errors/`.
- `summary.txt`: what `run_tests.sh` prints.

Last run: 354 tests, 354 PASS, 0 FAIL. The 6 source files load with no
error and no warning.

There are 4 kinds of test (see `tests/check.pl`): the query must
succeed, must fail, must stop with an error, or `findall` must give
exactly the expected list of answers, in order. The expected answers
are written by hand in the test files.

## Predicates and number of tests

| Predicate | Slides | Tests |
|-----------|--------|-------|
| `man/1`, `mortal/1` | 7, 10 | 8 |
| `p/2`, `g/2` (john, jim) | 12 | 11 |
| `e`, `f`, `b`, `c`, `a` | 20, 26 | 13 |
| unification with `=` | 23 | 9 |
| `p/2` (parent) | 21 | 14 |
| `g/2` (grandparent) | 21, 22, 27, 28 | 18 |
| loading with `consult` and `[ ]` | 29 | 2 |
| `likes/2` | 29, 30 | 15 |
| `likes/2` with `_`, capital letters, closed world | 30, 31 | 9 |
| `is` and the predefined functions | 32 | 27 |
| comparisons | 32 | 17 |
| type checks | 32 | 21 |
| `f/2` | 33 | 14 |
| `g/2` (2*x) | 33 | 10 |
| `speaks/2` | 34 | 11 |
| `talkswith/2` | 34, 36, 37 | 19 |
| `factorial/2` | 34, 35 | 18 |
| `fib/2` | 34 | 15 |
| list notation | 38 | 10 |
| built-in `append/3` | 38 | 5 |
| built-in `length/2` | 38 | 5 |
| built-in `reverse/2` | 38 | 5 |
| built-in `member/2` | 38 | 4 |
| built-in `sort/2` | 38 | 5 |
| `my_member/2` | 39 | 16 |
| `append1/3` | 40 | 21 |
| `f/2` with the cut | 41 | 12 |
| `bsort/2` | 42 | 20 |
| Total | | 354 |

## The queries of the slides

| Slide | Query | On the slide | SWI-Prolog |
|-------|-------|--------------|------------|
| 7 | `mortal(socrates)` | the goal to prove | true |
| 20, 26 | `c` | proved | true |
| 22, 27 | `g(victoria, george5)` | proved | true |
| 28 | `g(victoria, X)` | all the grandchildren of Victoria | `X = george5` |
| 23 | `brotherof(john,X) = brotherof(Y,bill)` | X -> bill, Y -> john | the same |
| 29 | `likes(mary,X)` | the people that Mary likes | `X = sue`, `X = tom` |
| 32 | `X is 4+5` | example, no answer shown | `X = 9` |
| 32 | `X is sin(pi/2)` | example, no answer shown | `X = 1.0` |
| 32 | `number(5)` | example, no answer shown | true |
| 35 | `factorial(4, X)` | 24, with the trace | `X = 24`, same Call and Exit lines |
| 36 | `talkswith(bob,allen)` | fail | false |
| 37 | `talkswith(Who,allen)` | the drawing stops when the first try (Who = allen) fails | `Who = mary` |
| 40 | `append([english, russian], [spanish], L)` | the 3 steps of the drawing | `L = [english,russian,spanish]` |
| 42 | `bsort([5,2,3,1], Ans)` | `Ans = [1, 2, 3, 5]` then `No` | `Ans = [1,2,3,5]` then `false` |

## Slide code that was corrected or renamed

| Slide | On the slide | Here | Why |
|-------|--------------|------|-----|
| 39 | `member` | `my_member` | `member/2` already exists in SWI-Prolog. A file can define its own, but then the built-in one is hidden. With another name both are tested. The two clauses are not changed. |
| 40 | `append([],X,X).` then `append1([H\|T],Y,[H\|Z]) :- append1(T,Y,Z).` | both clauses are called `append1` | With two names `append1` has no clause for `[]` and always fails (`test_output/error_slide40_append_as_written.txt`). |
| 41 | `f(X,5) :-.` | `f(_,5).` | Syntax error, nothing follows `:-` (`test_output/error_slide41_cut_as_written.txt`). `_` because the variable is not used. |
| 7, 10, 12, 20, 21 | formulas with `->` and `<-` | Prolog clauses with `:-` | These slides use the logic notation. |
| 29 | file `likes.pl` | `03_likes.pl` | The files are numbered in slide order. |

## Where SWI-Prolog and the slides differ

- Slides 33 and 41: the formula is `if x=0 then 1 else 5`. The rule of
  slide 33 has `X>0`, so `f(-3,Y)` has no answer. Slide 41 says the
  version with the cut is the same. `f(x,Y)` gives the same answer for
  x >= 0, but with the cut `f(-3,Y)` gives 5 and `f(0,5)` is true.
- Slide 37: the drawing shows only the first try. The full answer of
  `talkswith(Who,allen)` is `Who = mary`.
- Slide 40: the drawing writes `[Z]` in the calls after the first one.
  `append([russian],[spanish],[Z])` has no answer, the call that
  really happens is `append([russian],[spanish],Z)`.
- Slide 42: SWI-Prolog 11 prints `false` where the slide prints `No`,
  and `trace(bsort/2)` does not print the `Redo` line. The Call and
  Exit lines are the same.
- Slide 12: the conclusion has `p(bob,z)`. With the fact `p(john, jim)`
  the subgoal that is left is `p(jim,z)`.
- A predicate that does not exist at all (the test `d`) is an error in
  SWI-Prolog, not `false`.

## Not included

- The slides with only text or formulas: 1 to 6, 8, 9, 11, 13 to 19,
  24, 25.
- Slide 35, `trace, p/2`: this form starts the step by step tracer,
  which waits for the keyboard. Only `trace(factorial/2)` is run.
