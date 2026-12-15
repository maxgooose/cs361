(* tests for 02_functions.sml, run from the sml folder *)
use "tests/check.sml";
use "02_functions.sml";

val _ = section "double (slide 17)";
val _ = checkInt ("double(222)", double(222), 444);
val _ = checkInt ("double(0)", double(0), 0);
val _ = checkInt ("double(1)", double(1), 2);
val _ = checkInt ("double(~4)", double(~4), ~8);
val _ = checkInt ("double(double(3))", double(double(3)), 12);

val _ = section "max (slide 18)";
val _ = checkInt ("max(3,2,2)", max(3,2,2), 3);
val _ = checkInt ("max(1,2,3)", max(1,2,3), 3);
val _ = checkInt ("max(1,3,2)", max(1,3,2), 3);
val _ = checkInt ("max(2,1,3)", max(2,1,3), 3);
val _ = checkInt ("max(2,3,1)", max(2,3,1), 3);
val _ = checkInt ("max(3,1,2)", max(3,1,2), 3);
val _ = checkInt ("max(3,2,1)", max(3,2,1), 3);
val _ = checkInt ("max(2,2,2)", max(2,2,2), 2);
val _ = checkInt ("max(3,3,1)", max(3,3,1), 3);
val _ = checkInt ("max(3,1,3)", max(3,1,3), 3);
val _ = checkInt ("max(1,3,3)", max(1,3,3), 3);
val _ = checkInt ("max(0,0,0)", max(0,0,0), 0);
val _ = checkInt ("max(~1,~2,~3)", max(~1,~2,~3), ~1);
val _ = checkInt ("max(~5,0,~7)", max(~5,0,~7), 0);
val _ = checkInt ("max(~3,~3,~9)", max(~3,~3,~9), ~3);

(* no negative argument: it would never get to 0 *)
val _ = section "factorial (slide 19)";
val _ = checkInt ("factorial(0)", factorial(0), 1);
val _ = checkInt ("factorial(1)", factorial(1), 1);
val _ = checkInt ("factorial(2)", factorial(2), 2);
val _ = checkInt ("factorial(5)", factorial(5), 120);
val _ = checkInt ("factorial(10)", factorial(10), 3628800);
val _ = checkInt ("factorial(12)", factorial(12), 479001600);
val _ = checkInt ("factorial(6)", factorial(6), 6 * factorial(5));

(* positive integers only, like on the slide *)
val _ = section "gcd (slide 20)";
val _ = checkInt ("gcd(12,30)", gcd(12,30), 6);
val _ = checkInt ("gcd(1,20)", gcd(1,20), 1);
val _ = checkInt ("gcd(126,2357)", gcd(126,2357), 1);
val _ = checkInt ("gcd(125,56345)", gcd(125,56345), 5);
val _ = checkInt ("gcd(30,12)", gcd(30,12), 6);
val _ = checkInt ("gcd(20,1)", gcd(20,1), 1);
val _ = checkInt ("gcd(1,1)", gcd(1,1), 1);
val _ = checkInt ("gcd(7,7)", gcd(7,7), 7);
val _ = checkInt ("gcd(17,5)", gcd(17,5), 1);
val _ = checkInt ("gcd(100,10)", gcd(100,10), 10);
val _ = checkInt ("gcd(10,100)", gcd(10,100), 10);
val _ = checkInt ("gcd(48,36)", gcd(48,36), 12);
val _ = checkInt ("gcd(1071,462)", gcd(1071,462), 21);
