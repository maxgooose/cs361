(* Tests for 05_higher_order.sml (slides 41 to 44).
   Run from the sml folder:  sml tests/test_05_higher_order.sml *)
use "tests/check.sml";
use "05_higher_order.sml";

val _ = section "square (slide 41)";
val _ = checkInt ("square(0)", square(0), 0);
val _ = checkInt ("square(1)", square(1), 1);
val _ = checkInt ("square(3)", square(3), 9);
val _ = checkInt ("square(~3)", square(~3), 9);
val _ = checkInt ("square(12)", square(12), 144);

val _ = section "double (slide 17, used on slide 42)";
val _ = checkInt ("double(0)", double(0), 0);
val _ = checkInt ("double(7)", double(7), 14);
val _ = checkInt ("double(~7)", double(~7), ~14);

val _ = section "apply (slides 41 to 43)";
val _ = checkIntList ("apply(square,[2,3,4])", apply(square,[2,3,4]), [4,9,16]);
val _ = checkIntList ("apply(double,[1,3,5,7])", apply(double,[1,3,5,7]), [2,6,10,14]);
val _ = checkIntList ("apply(square,[])", apply(square,[]), []);
val _ = checkIntList ("apply(square,[5])", apply(square,[5]), [25]);
val _ = checkIntList ("apply(double,[~1,0,1])", apply(double,[~1,0,1]), [~2,0,2]);
val _ = checkBoolList ("apply(not,[true,false])", apply(not,[true,false]), [false,true]);
(* the result list can have another type than the argument list *)
val _ = checkIntList ("apply(hd,[[1,2],[3]])", apply(hd,[[1,2],[3]]), [1,3]);
val _ = checkStringList ("apply(Int.toString,[1,2])", apply(Int.toString,[1,2]), ["1","2"]);
val _ = checkIntList ("apply(square,apply(double,[1,2]))", apply(square,apply(double,[1,2])), [4,16]);
(* slide 43: map is the curried version of apply *)
val _ = checkIntList ("apply(square,[1,2,3]) against map", apply(square,[1,2,3]), map square [1,2,3]);
val _ = checkIntList ("apply(double,[]) against map", apply(double,[]), map double []);

(* slide 43 gives the type of map as ('a -> 'b) -> 'a list -> 'b list.
   The next line makes the REPL print it. *)
map;

val _ = section "exp (slide 43)";
val _ = checkInt ("exp(2,0)", exp(2,0), 1);
val _ = checkInt ("exp(2,1)", exp(2,1), 2);
val _ = checkInt ("exp(2,10)", exp(2,10), 1024);
val _ = checkInt ("exp(3,4)", exp(3,4), 81);
val _ = checkInt ("exp(10,3)", exp(10,3), 1000);
val _ = checkInt ("exp(1,30)", exp(1,30), 1);
val _ = checkInt ("exp(0,0)", exp(0,0), 1);
val _ = checkInt ("exp(0,5)", exp(0,5), 0);
val _ = checkInt ("exp(~2,3)", exp(~2,3), ~8);
val _ = checkInt ("exp(~2,4)", exp(~2,4), 16);
(* not called with a negative y: the pattern 0 is never reached *)

val _ = section "exp1, corrected (slide 43)";
val _ = checkInt ("exp1 2 0", exp1 2 0, 1);
val _ = checkInt ("exp1 2 1", exp1 2 1, 2);
val _ = checkInt ("exp1 2 10", exp1 2 10, 1024);
val _ = checkInt ("exp1 3 4", exp1 3 4, 81);
val _ = checkInt ("exp1 10 3", exp1 10 3, 1000);
val _ = checkInt ("exp1 1 30", exp1 1 30, 1);
val _ = checkInt ("exp1 0 0", exp1 0 0, 1);
val _ = checkInt ("exp1 0 5", exp1 0 5, 0);
val _ = checkInt ("exp1 ~2 3", exp1 ~2 3, ~8);
val _ = checkInt ("exp1 ~2 4", exp1 ~2 4, 16);
val _ = checkInt ("exp1 5 3 against exp(5,3)", exp1 5 3, exp(5,3));

val _ = section "exp1 partially applied (slide 44)";
val powersOf3 = exp1 3;
val powersOf10 = exp1 10;
val _ = checkInt ("powersOf3 0", powersOf3 0, 1);
val _ = checkInt ("powersOf3 1", powersOf3 1, 3);
val _ = checkInt ("powersOf3 4", powersOf3 4, 81);
val _ = checkInt ("powersOf10 0", powersOf10 0, 1);
val _ = checkInt ("powersOf10 1", powersOf10 1, 10);
val _ = checkInt ("powersOf10 6", powersOf10 6, 1000000);
val _ = checkIntList ("map (exp1 3) [0,1,2,3]", map (exp1 3) [0,1,2,3], [1,3,9,27]);
val _ = checkIntList ("apply(exp1 2,[0,1,2,3,4])", apply(exp1 2,[0,1,2,3,4]), [1,2,4,8,16]);
