(* 02_functions.sml
   SML slides 17 to 20: defining functions, explicit types, recursion.
   Run:  sml 02_functions.sml *)

(* slide 17: slide type  int -> int *)
fun double(x) = 2*x;
double(222);             (* val it = 444 : int *)

(* slide 18:
   double(2.0);
   Type error on purpose (operator domain int, operand real), so it is
   not loaded here. It is run in errors/slide18_double_real.sml. *)

(* slide 18: types given explicitly. slide type  int * int * int -> int *)
fun max(x:int,y:int,z:int) =
    if ((x>y) andalso (x>z)) then x
       else (if (y>z) then y else z);
max(3,2,2);              (* val it = 3 : int *)

(* slide 19: recursive definition. slide type  int -> int *)
fun factorial(x) = if x=0 then 1
    else x*factorial(x-1);
factorial(5);            (* val it = 120 : int *)
factorial(10);           (* val it = 3628800 : int *)

(* slide 20: greatest common divisor of two positive integers.
   slide type  int * int -> int *)
fun gcd(m,n):int = if m=n then n
                   else if m>n then gcd(m-n,n)
                              else gcd(m,n-m);
gcd(12,30);              (* val it = 6 : int *)
gcd(1,20);               (* val it = 1 : int *)
gcd(126,2357);           (* val it = 1 : int *)
gcd(125,56345);          (* val it = 5 : int *)
