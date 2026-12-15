(* 01_basics.sml
   SML slides 7 and 13 to 16: first function, expressions typed at the
   prompt, simple types, binding names to values.
   Run:  sml 01_basics.sml
   The "- " prompt of the slides is left out. The comment after a line
   is the answer printed on the slide. *)

(* slide 7: f(x,y) = x^2 + y + 1.5 written in SML *)
fun f(x,y) = x*x+y+1.5;

(* slide 13: first SML example *)
3;                       (* val it = 3 : int *)

(* slide 14: arithmetic operators *)
3+2;                     (* val it = 5 : int *)

(* slide 14, as written:
   sqrt(2.0);
   SML/NJ 2026.3 rejects it: "unbound variable or constructor: sqrt"
   (run saved in test_output/error_slide14_sqrt.txt).
   Corrected: sqrt is in the Math structure. *)
Math.sqrt(2.0);          (* val it = 1.41421356237309 : real *)

(* slide 14: booleans *)
not(true);               (* val it = false : bool *)
true andalso false;      (* val it = false : bool *)

(* slide 15: examples of values of the simple types.
   The slide prints the minus sign of SML as a wide tilde. *)
~1.2;                    (* real *)
1.5e12;                  (* real *)
~12;                     (* int *)
14;                      (* int *)
3 + 5;                   (* int *)
true;                    (* bool *)
not(true);               (* bool *)
"nine";                  (* string *)
"";                      (* string *)

(* slide 16: binding names to values *)
val three = 3;           (* val three = 3 : int *)
three;                   (* val it = 3 : int *)
val five = 3+2;          (* val five = 5 : int *)
three + five;            (* val it = 8 : int *)
