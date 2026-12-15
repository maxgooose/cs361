(* 06_datatypes.sml: slides 46 and 47 *)

(* slide 46: datatype Nat *)
datatype Nat = Zero | Suc of Nat;

(* slide 46: plus *)
fun plus n Zero = n
| plus n (Suc(p)) = Suc(plus n p);
plus (Suc(Zero)) (Suc(Zero));

(* slide 46: times *)
fun times n Zero = Zero
| times n (Suc(p)) = plus (times n p) n ;
times (Suc(Zero)) (Suc(Zero));

(* slide 47: natint *)
fun natint Zero = 0
| natint (Suc(n)) = natint(n) + 1;
natint(Suc(Suc(Suc(Zero))));

(* slide 47: intnat *)
fun intnat 0 = Zero
| intnat n = Suc(intnat(n-1));
intnat(3);
