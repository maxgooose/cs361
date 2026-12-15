(* Tests for 01_basics.sml (slides 7, 13 to 16).
   Run from the sml folder:  sml tests/test_01_basics.sml *)
use "tests/check.sml";
use "01_basics.sml";

val _ = section "f (slide 7), f(x,y) = x*x + y + 1.5";
val _ = checkReal ("f(0.0,0.0)", f(0.0,0.0), 1.5);
val _ = checkReal ("f(1.0,1.0)", f(1.0,1.0), 3.5);
val _ = checkReal ("f(2.0,3.0)", f(2.0,3.0), 8.5);
val _ = checkReal ("f(~2.0,3.0)", f(~2.0,3.0), 8.5);
val _ = checkReal ("f(0.0,~1.5)", f(0.0,~1.5), 0.0);
val _ = checkReal ("f(0.5,0.25)", f(0.5,0.25), 2.0);
val _ = checkReal ("f(10.0,~101.5)", f(10.0,~101.5), 0.0);

val _ = section "expressions (slides 13 and 14)";
val _ = checkInt ("3", 3, 3);
val _ = checkInt ("3+2", 3+2, 5);
val _ = checkReal ("Math.sqrt(2.0)", Math.sqrt(2.0), 1.41421356237309);
val _ = checkReal ("Math.sqrt(0.0)", Math.sqrt(0.0), 0.0);
val _ = checkReal ("Math.sqrt(1.0)", Math.sqrt(1.0), 1.0);
val _ = checkReal ("Math.sqrt(4.0)", Math.sqrt(4.0), 2.0);
(* the square root of a negative number is not a number *)
val _ = checkBool ("Real.isNan(Math.sqrt(~1.0))", Real.isNan(Math.sqrt(~1.0)), true);
val _ = checkBool ("not(true)", not(true), false);
val _ = checkBool ("not(false)", not(false), true);
val _ = checkBool ("true andalso false", true andalso false, false);
val _ = checkBool ("true andalso true", true andalso true, true);
val _ = checkBool ("false andalso true", false andalso true, false);
val _ = checkBool ("false andalso false", false andalso false, false);
val _ = checkBool ("true orelse false", true orelse false, true);
val _ = checkBool ("false orelse true", false orelse true, true);
val _ = checkBool ("true orelse true", true orelse true, true);
val _ = checkBool ("false orelse false", false orelse false, false);

val _ = section "values of the simple types (slide 15)";
val _ = checkReal ("~1.2", ~1.2, 0.0 - 1.2);
val _ = checkReal ("1.5e12", 1.5e12, 1500000000000.0);
val _ = checkInt ("~12", ~12, 0 - 12);
val _ = checkInt ("~12 + 14", ~12 + 14, 2);
val _ = checkInt ("3 + 5", 3 + 5, 8);
val _ = checkBool ("not(true)", not(true), false);
val _ = checkInt ("size \"nine\"", size "nine", 4);
val _ = checkInt ("size \"\"", size "", 0);
val _ = checkString ("\"nine\" ^ \"\"", "nine" ^ "", "nine");

val _ = section "bindings (slide 16)";
val _ = checkInt ("three", three, 3);
val _ = checkInt ("five", five, 5);
val _ = checkInt ("three + five", three + five, 8);
val _ = checkInt ("five - three", five - three, 2);
