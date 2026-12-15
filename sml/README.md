# SML code from the slides

All the SML code from the SML slides, tested with SML/NJ. Every piece of
code has a comment with its slide number (the page number in the PDF).

## Files

| File | Slides | Contents |
|------|--------|----------|
| `01_basics.sml` | 7, 13-16 | first function, expressions at the prompt, simple types, val bindings |
| `02_functions.sml` | 17-20 | double, max, factorial, gcd |
| `03_tuples_lists.sml` | 22-36 | tuples, lists, hd, tl, ::, concat, length, doubleall, reverse, equality |
| `04_patterns.sml` | 38-40 | reverse and fact with patterns, reverse1 |
| `05_higher_order.sml` | 41-44 | apply, square, exp, curried exp1, partial application |
| `06_datatypes.sml` | 46-47 | Nat, plus, times, natint, intnat |
| `07_binary_trees.sml` | 48-55 | BinaryTree, lookup, inorder, preorder, postorder, subtrees, label, sample trees |
| `errors/` | 14, 18, 23, 24, 28, 36, 40 | the lines from the slides that give an error |
| `tests/` | | one test file for each source file, and `check.sml` that prints the results |
| `test_output/` | | the saved output of the runs |
| `run_tests.sh` | | runs everything |

## How to run

You need SML/NJ (I used version 2026.3). From this folder:

    ./run_tests.sh

It loads every file, runs all the tests and writes what SML prints into
`test_output/`. To run only one file: `sml 02_functions.sml` or
`sml tests/test_02_functions.sml`.

## What I changed from the slides

- Slide 14: `sqrt(2.0)` gives "unbound variable" in my SML/NJ, so I used `Math.sqrt(2.0)`.
- Slide 40: `reverse1` calls `reverse` and not itself, so it still does not take a list of reals. I changed the call to `reverse1`.
- Slide 43: `exp1 x y-1` is read as `(exp1 x y) - 1` and never stops. I wrote `exp1 x (y-1)`.
- Some slides show a line that gives an error on purpose (like `1.2 = 1.2`, because real is not an equality type). SML stops loading a file at the first error, so each of these lines has its own small file in `errors/`.

For the three fixes the line from the slide is still there in a comment.
`reverse` is defined two times on the slides (35 and 38), so the two
versions are in two files.

## Testing

For each function I first used the calls from the slides and then added
edge cases: the empty list, a list with one element, 0, 1, negative
numbers, the empty tree, and `label(btempty)` which has to raise the
exception. Every test prints one line with the call, what came back,
what was expected and PASS or FAIL. The last run has 319 tests and all
of them pass, and the 8 files in `errors/` give their error. The
`load_*.txt` files in `test_output/` show the type SML infers for each
function. My SML/NJ prints a few things a bit differently from the
slides, for example `<fn>` instead of `fn`.
