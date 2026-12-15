(* 05_higher_order.sml: slides 41 to 44 *)

(* slide 41: apply *)
fun apply(f,L) =
    if (L=[]) then []
    else f(hd(L))::(apply(f,tl(L)));

(* slide 41: square *)
fun square(x) = (x:int)*x;
apply(square,[2,3,4]);

(* slide 17: double, needed for slide 42 *)
fun double(x) = 2*x;

(* slide 42: apply with double *)
apply(double,[1,3,5,7]);

(* slide 43: apply again, same as slide 41 *)
fun apply(f,L) =
if (L=[]) then []
else f(hd(L))::(apply(f,tl(L)));

(* slide 43: exp *)
fun exp(x,0) = 1
| exp(x,y) = x * exp(x,y-1);

(* slide 43: exp1, the curried exp
   fun exp1 x 0 = 1
   | exp1 x y = x * exp1 x y-1;
   added parentheses around y-1, without them it never stops *)
fun exp1 x 0 = 1
| exp1 x y = x * exp1 x (y-1);

(* slide 44: partial application *)
exp1 3;
exp1 10;
