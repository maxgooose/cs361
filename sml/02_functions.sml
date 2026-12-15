(* 02_functions.sml: slides 17 to 20 *)

(* slide 17: double *)
fun double(x) = 2*x;
double(222);

(* slide 18: double(2.0); is a type error, see errors/slide18_double_real.sml *)

(* slide 18: max with explicit types *)
fun max(x:int,y:int,z:int) =
    if ((x>y) andalso (x>z)) then x
       else (if (y>z) then y else z);
max(3,2,2);

(* slide 19: factorial *)
fun factorial(x) = if x=0 then 1
    else x*factorial(x-1);
factorial(5);
factorial(10);

(* slide 20: gcd *)
fun gcd(m,n):int = if m=n then n
                   else if m>n then gcd(m-n,n)
                              else gcd(m,n-m);
gcd(12,30);
gcd(1,20);
gcd(126,2357);
gcd(125,56345);
