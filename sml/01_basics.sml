(* 01_basics.sml: slides 7 and 13 to 16 *)

(* slide 7: f(x,y) = x^2 + y + 1.5 *)
fun f(x,y) = x*x+y+1.5;

(* slide 13: first example *)
3;

(* slide 14: arithmetic *)
3+2;

(* slide 14: sqrt(2.0);
   changed to Math.sqrt, sqrt alone is unbound in my SML/NJ *)
Math.sqrt(2.0);

(* slide 14: booleans *)
not(true);
true andalso false;

(* slide 15: values of the simple types *)
~1.2;
1.5e12;
~12;
14;
3 + 5;
true;
not(true);
"nine";
"";

(* slide 16: binding names to values *)
val three = 3;
three;
val five = 3+2;
three + five;
