(* 05_higher_order.sml
   SML slides 41 to 44: higher-order functions, curried functions,
   partially instantiated functions.
   Run:  sml 05_higher_order.sml *)

(* slide 41: apply f to every element of a list.
   slide type  (''a -> 'b) * ''a list -> 'b list *)
fun apply(f,L) =
    if (L=[]) then []
    else f(hd(L))::(apply(f,tl(L)));

(* slide 41: slide type  int -> int *)
fun square(x) = (x:int)*x;
apply(square,[2,3,4]);       (* val it = [4,9,16] : int list *)

(* slide 42 uses double from slide 17 (02_functions.sml).
   It is repeated here so that this file loads by itself. *)
fun double(x) = 2*x;

(* slide 42 *)
apply(double,[1,3,5,7]);     (* val it = [2,6,10,14] : int list *)

(* slide 43, example 1: apply is shown again, same definition as slide 41 *)
fun apply(f,L) =
if (L=[]) then []
else f(hd(L))::(apply(f,tl(L)));

(* slide 43, example 2: x to the power y. slide type  int * int -> int *)
fun exp(x,0) = 1
| exp(x,y) = x * exp(x,y-1);

(* slide 43, as written (curried form of exp):

   fun exp1 x 0 = 1
   | exp1 x y = x * exp1 x y-1;

   Function application binds tighter than -, so the second clause
   means x * (exp1 x y) - 1. The recursive call has the same y, so it
   never reaches 0 and never stops for any y other than 0.
   Corrected: parentheses around y-1. slide type  int -> int -> int *)
fun exp1 x 0 = 1
| exp1 x y = x * exp1 x (y-1);

(* slide 44: partially instantiated functions, both of type int -> int *)
exp1 3;                      (* computes the powers of 3 *)
exp1 10;                     (* computes the powers of 10 *)
