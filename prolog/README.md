# Prolog code from the slides

All the Prolog code from the Prolog slides (42 slides), with my tests and
the saved output. I ran it with SWI-Prolog 11.0.2. The slide numbers are
the page numbers of the PDF.

## Files

| File | Slides | What is in it |
|------|--------|---------------|
| `01_logic_programs.pl` | 7, 10, 12, 20, 26 | Socrates, the resolution example, the program with e, f, b, c, a |
| `02_royal_family.pl` | 21, 22, 27, 28 | the royal family, parent `p` and grandparent `g` |
| `03_likes.pl` | 29 to 31 | `likes` |
| `04_functions_and_recursion.pl` | 32 to 37 | `f`, `g`, `speaks`, `talkswith`, `factorial`, `fib` |
| `05_lists.pl` | 38 to 40 | `my_member`, `append1` |
| `06_cut.pl` | 41, 42 | `f` with the cut, `bsort` |
| `errors/` | 40, 41 | the two pieces that do not work the way they are written |
| `tests/` | | `check.pl` (the helper), one test file per source file, the two traces |
| `test_output/` | | the output of the last run |

The slides use the names `f`, `g` and `p` for more than one example, so
I load one source file at a time. Slides 23, 32 and 38 only use
built-ins (unification, `is`, comparisons, type checks, lists), so they
are only in the test files.

## How to run

    cd prolog
    ./run_tests.sh

For one file: `swipl 03_likes.pl` to type queries, or
`swipl -q -g halt tests/test_03_likes.pl` to run its tests.

## What I changed from the slides

- Slide 39: `member` is called `my_member`, because `member` is already a built-in.
- Slide 40: the first clause is called `append` and the second `append1`, so it never finds an answer. I called both `append1`.
- Slide 41: `f(X,5) :-.` is a syntax error, I wrote `f(_,5).`
- Slides 7, 10, 12, 20, 21 are written with formulas and arrows, I wrote them as clauses with `:-`.

## Where SWI-Prolog answers differently from the slide

- Slide 41 says f with the cut is the same as the f of slide 33. Two queries are different: `f(-3,Y)` gives 5 with the cut and no answer without it, and `f(0,5)` is true with the cut and false without it.
- Slide 37: the drawing ends on fail after the first try. SWI-Prolog continues and answers `Who = mary`.
- Slide 40: the drawing has `[Z]` in the second call. `append([russian],[spanish],[Z])` has no answer, with `Z` the answer is `[russian,spanish]`.
- Slide 42: SWI-Prolog prints `false` and not `No`, and its trace has no `Redo` line.

## Testing

Every test is one line in a test file and prints
`PASS | query | got ... | expected ...` (variables show up as A, B, C).
I wrote the expected answers by hand. For each predicate there are
queries that succeed, queries that fail, queries with a variable where
`findall` collects all the answers, and edge cases like the empty list,
0, 1, negative numbers and a variable where a number is needed (that
one gives an error). The queries of the slides are all in there.
Last run: 354 tests, 354 passed, 0 failed, and the 6 files load with no
warnings. `run_tests.sh` writes everything in `test_output/`: the test
output, the traces of slides 35 and 42, the output of the two files in
`errors/` and its own summary.
