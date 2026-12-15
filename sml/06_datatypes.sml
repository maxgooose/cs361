(* 06_datatypes.sml
   SML slides 46 and 47: the datatype Nat and its functions.
   Run:  sml 06_datatypes.sml *)

(* slide 46: natural numbers, Zero or the successor of a Nat *)
datatype Nat = Zero | Suc of Nat;

(* slide 46: addition. slide type  Nat -> Nat -> Nat *)
fun plus n Zero = n
| plus n (Suc(p)) = Suc(plus n p);
plus (Suc(Zero)) (Suc(Zero));    (* val it = Suc (Suc Zero) : Nat *)

(* slide 46: multiplication. slide type  Nat -> Nat -> Nat *)
fun times n Zero = Zero
| times n (Suc(p)) = plus (times n p) n ;
times (Suc(Zero)) (Suc(Zero));   (* val it = Suc Zero : Nat *)

(* slide 47: Nat to int. slide type  Nat -> int *)
fun natint Zero = 0
| natint (Suc(n)) = natint(n) + 1;
natint(Suc(Suc(Suc(Zero))));     (* val it = 3 : int *)

(* slide 47: int to Nat. slide type  int -> Nat *)
fun intnat 0 = Zero
| intnat n = Suc(intnat(n-1));
intnat(3);                       (* val it = Suc (Suc (Suc Zero)) : Nat *)
