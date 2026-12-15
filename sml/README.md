# SML code from the slides

All the SML code of the SML slides (the 55-slide deck), run with SML/NJ,
with tests and the saved output of the runs. Slide numbers are the page
numbers of the slides PDF.

## Files

| File | Slides | Contents |
|------|--------|----------|
| `01_basics.sml` | 7, 13 to 16 | first function `f`, expressions typed at the prompt, simple types, `val` bindings |
| `02_functions.sml` | 17 to 20 | `double`, `max`, `factorial`, `gcd` |
| `03_tuples_lists.sml` | 22 to 36 | tuples, lists, `hd`, `tl`, `::`, `concat`, `length`, `doubleall`, `reverse` (if/then/else), equality operators |
| `04_patterns.sml` | 38 to 40 | `reverse` by patterns, `fact`, `reverse1` |
| `05_higher_order.sml` | 41 to 44 | `apply`, `square`, `exp`, curried `exp1`, partial application |
| `06_datatypes.sml` | 46, 47 | datatype `Nat`, `plus`, `times`, `natint`, `intnat` |
| `07_binary_trees.sml` | 48 to 55 | datatype `BinaryTree`, `lookup`, `inorder`, `preorder`, `postorder`, `left_subtree`, `right_subtree`, `label` and its exception, the sample trees |
| `errors/` | 14, 18, 23, 24, 28, 36, 40 | the slide lines that SML rejects, one small file each |
| `tests/check.sml` | | the helpers that print one line per test |
| `tests/test_NN_*.sml` | | the tests for the source file with the same number |
| `test_output/` | | the saved output of the last run |
| `run_tests.sh` | | runs everything again and rewrites `test_output/` |

Each piece of code has the slide number in a comment above it. The
slides that are not listed have no SML code (text, or code in another
language).

## How to run

SML/NJ is needed (`sml`). I used Standard ML of New Jersey 2026.3.

    cd sml
    ./run_tests.sh

One file at a time, from the `sml` folder:

    sml 02_functions.sml
    sml tests/test_02_functions.sml

The test files load `tests/check.sml` and their source file with `use`,
so they have to be started from the `sml` folder.

## Proof of testing

`test_output/` is written by `run_tests.sh`, nothing in it is typed by hand.

- `load_NN_*.txt`: what the REPL prints when a source file is loaded.
  This is where the inferred type of every function can be read.
- `test_NN_*.txt`: the tests. One line per test:
  `PASS | what was called | got ... | expected ...`
- `error_*.txt`: the error message for each file of `errors/`.

Last run: 319 tests, 319 PASS, 0 FAIL. The 8 files of `errors/` are all
rejected, as expected.

Reading the output:

- SML/NJ 2026.3 prints `<fn>` where the slides print `fn`.
- `Warning: calling polyEqual` is printed for the functions that use `=`
  on a list of any type (the ones with `''a` in their type).
- `Warning: type vars not generalized` after `concat([],[])` and
  `reverse nil` is the warning shown on slides 32 and 35.

## Functions and number of tests

The type is the one inferred by SML/NJ (copied from `test_output/load_*.txt`).
Where the slide gives a type, it is the same one.

| Function | Slide | Inferred type | Tests |
|----------|-------|---------------|-------|
| `f` | 7 | `real * real -> real` | 7 |
| `double` | 17 | `int -> int` | 8 |
| `max` | 18 | `int * int * int -> int` | 15 |
| `factorial` | 19 | `int -> int` | 7 |
| `gcd` | 20 | `int * int -> int` | 13 |
| `concat` | 31 | `''a list * ''a list -> ''a list` | 13 |
| `length` | 33 | `''a list -> int` | 9 |
| `doubleall` | 34 | `int list -> int list` | 7 |
| `reverse` (if/then/else) | 35 | `''a list -> ''a list` | 10 |
| `reverse` (patterns) | 38 | `'a list -> 'a list` | 12 |
| `fact` | 39 | `int -> int` | 7 |
| `reverse1` (corrected) | 40 | `'a list -> 'a list` | 11 |
| `apply` | 41, 43 | `(''a -> 'b) * ''a list -> 'b list` | 11 |
| `square` | 41 | `int -> int` | 5 |
| `exp` | 43 | `int * int -> int` | 10 |
| `exp1` (corrected) | 43, 44 | `int -> int -> int` | 19 |
| `plus` | 46 | `Nat -> Nat -> Nat` | 8 |
| `times` | 46 | `Nat -> Nat -> Nat` | 9 |
| `natint` | 47 | `Nat -> int` | 5 |
| `intnat` | 47 | `int -> Nat` | 5 |
| `lookup` | 49 | `int BinaryTree * int -> bool` | 21 |
| `inorder` | 50 | `'a BinaryTree -> 'a list` | 7 |
| `preorder` | 50 | `'a BinaryTree -> 'a list` | 7 |
| `postorder` | 50 | `'a BinaryTree -> 'a list` | 7 |
| `left_subtree` | 53 | `'a BinaryTree -> 'a BinaryTree` | 6 |
| `right_subtree` | 53 | `'a BinaryTree -> 'a BinaryTree` | 6 |
| `label` | 53 | `'a BinaryTree -> 'a` | 10 |

`double` has 5 tests in `test_02` and 3 in `test_05`. `exp1` has 11 tests
with both arguments and 8 partially applied (slide 44).

Tests of the code that is not a function definition:

| What | Slides | Tests |
|------|--------|-------|
| expressions at the prompt | 13, 14 | 17 |
| values of the simple types | 15 | 9 |
| `val` bindings | 16 | 4 |
| tuples and `#i` | 22, 23 | 10 |
| `hd` | 26 | 4 |
| `tl` | 26 | 4 |
| `::` | 28 | 5 |
| equality of lists and tuples | 28, 30, 36 | 11 |

The tests use the calls of the slides first, then the edge cases: the
empty list, a list of one element, 0, 1, negative numbers, the empty
tree, and the calls that raise an exception (`hd []`, `tl []`,
`label(btempty)`). Functions that never stop on a negative number
(`factorial`, `fact`, `gcd`, `exp`, `exp1`, `intnat`) are not called
with one; there is a comment at that place in the test file.

## Slide code that had to be corrected

The slide version is kept in a comment above the corrected one.

| Slide | On the slide | Problem | Corrected |
|-------|--------------|---------|-----------|
| 14 | `sqrt(2.0);` | SML/NJ 2026.3 has no top-level `sqrt`: `unbound variable or constructor: sqrt` | `Math.sqrt(2.0);` |
| 40 | `reverse1(x::L) = reverse(L) @ [x];` | calls `reverse`, not `reverse1`. SML then infers `''a list -> ''a list`, not `'a list -> 'a list` as on the slide, and a list of reals is still refused | `reverse1(x::L) = reverse1(L) @ [x];` |
| 43 | `exp1 x y = x * exp1 x y-1;` | parsed as `x * (exp1 x y) - 1`: the recursive call has the same `y`, so it never stops | `exp1 x y = x * exp1 x (y-1);` |

The first two are shown by a real run: `test_output/error_slide14_sqrt.txt`
and `test_output/error_slide40_reverse1_as_written.txt`.

Not corrections, but places where the code is not simply copied:

- Slides 18, 23, 24, 28 and 36 show a line that is an error on purpose
  (`double(2.0)`, `#4(t3)`, `[1,[2]]`, `[1]::[2,3]`, `1.2 = 1.2`). A file
  stops loading at the first error, so each of these lines is in its own
  file in `errors/`, and its error message is saved in `test_output/`.
  The last one is the reason reals are never compared with `=` in the
  tests: `real` is not an equality type.
- `reverse` has two different definitions (slides 35 and 38). The first
  is in `03_tuples_lists.sml`, the second in `04_patterns.sml`, so both
  keep their name and both are tested.
- Slide 40 repeats the `reverse` of slide 35 and slide 53 repeats the
  datatype of slide 48. Both repeats are kept as comments: the first
  would replace the pattern version of `reverse`, the second would make
  a new type that `lookup` and the traversals do not accept.
- Slide 29 calls `concat` before slide 31 defines it, so these calls are
  placed after the definition.
- Slide 42 uses `double` from slide 17. It is repeated in
  `05_higher_order.sml` so that the file loads by itself.
