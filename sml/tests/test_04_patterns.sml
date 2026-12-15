(* tests for 04_patterns.sml, run from the sml folder *)
use "tests/check.sml";
use "04_patterns.sml";

(* lists of reals are turned into strings, they cannot be compared with = *)
val _ = section "reverse, pattern version (slide 38)";
val _ = checkIntList ("reverse [1,2,3]", reverse [1,2,3], [3,2,1]);
val _ = checkIntList ("reverse nil", reverse nil, []);
val _ = checkIntList ("reverse [1]", reverse [1], [1]);
val _ = checkIntList ("reverse [1,2]", reverse [1,2], [2,1]);
val _ = checkIntList ("reverse [1,2,1]", reverse [1,2,1], [1,2,1]);
val _ = checkIntList ("reverse [~1,0,1]", reverse [~1,0,1], [1,0,~1]);
val _ = checkStringList ("reverse [\"a\",\"b\",\"c\"]", reverse ["a","b","c"], ["c","b","a"]);
val _ = checkBoolList ("reverse [true,false]", reverse [true,false], [false,true]);
val _ = checkIntListList ("reverse [[1,2],[3]]", reverse [[1,2],[3]], [[3],[1,2]]);
val _ = checkIntList ("reverse (reverse [1,2,3,4])", reverse (reverse [1,2,3,4]), [1,2,3,4]);
val _ = checkStringList ("map Real.toString (reverse [1.5,2.5,3.5])",
                         map Real.toString (reverse [1.5,2.5,3.5]), ["3.5","2.5","1.5"]);
val _ = checkStringList ("map Real.toString (reverse [1.5])",
                         map Real.toString (reverse [1.5]), ["1.5"]);

(* no negative argument: it would never get to 0 *)
val _ = section "fact (slide 39)";
val _ = checkInt ("fact(0)", fact(0), 1);
val _ = checkInt ("fact(1)", fact(1), 1);
val _ = checkInt ("fact(2)", fact(2), 2);
val _ = checkInt ("fact(5)", fact(5), 120);
val _ = checkInt ("fact(10)", fact(10), 3628800);
val _ = checkInt ("fact(12)", fact(12), 479001600);
val _ = checkInt ("fact(6)", fact(6), 6 * fact(5));

(* the last two tests are the point of slide 40: reverse1 works on reals *)
val _ = section "reverse1, corrected (slide 40)";
val _ = checkIntList ("reverse1 [1,2,3]", reverse1 [1,2,3], [3,2,1]);
val _ = checkIntList ("reverse1 nil", reverse1 nil, []);
val _ = checkIntList ("reverse1 [1]", reverse1 [1], [1]);
val _ = checkIntList ("reverse1 [1,2]", reverse1 [1,2], [2,1]);
val _ = checkIntList ("reverse1 [~1,0,1]", reverse1 [~1,0,1], [1,0,~1]);
val _ = checkStringList ("reverse1 [\"a\",\"b\",\"c\"]", reverse1 ["a","b","c"], ["c","b","a"]);
val _ = checkIntListList ("reverse1 [[1,2],[3]]", reverse1 [[1,2],[3]], [[3],[1,2]]);
val _ = checkIntList ("reverse1 (reverse1 [1,2,3,4])", reverse1 (reverse1 [1,2,3,4]), [1,2,3,4]);
val _ = checkIntList ("reverse1 [1,2,3,4] against reverse", reverse1 [1,2,3,4], reverse [1,2,3,4]);
val _ = checkStringList ("map Real.toString (reverse1 [1.5,2.5,3.5])",
                         map Real.toString (reverse1 [1.5,2.5,3.5]), ["3.5","2.5","1.5"]);
val _ = checkStringList ("map Real.toString (reverse1 [~0.5,2.25])",
                         map Real.toString (reverse1 [~0.5,2.25]), ["2.25","~0.5"]);
