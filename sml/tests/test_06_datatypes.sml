(* Tests for 06_datatypes.sml (slides 46 and 47).
   Run from the sml folder:  sml tests/test_06_datatypes.sml *)
use "tests/check.sml";
use "06_datatypes.sml";

(* prints a Nat. Nat has no real in it, so two Nats can be compared with = *)
fun showNat Zero = "Zero"
  | showNat (Suc(n)) = "Suc(" ^ showNat n ^ ")";
val checkNat = check showNat;

val one   = Suc(Zero);
val two   = Suc(one);
val three = Suc(two);
val five  = Suc(Suc(three));
val six   = Suc(five);

val _ = section "plus (slide 46)";
val _ = checkNat ("plus (Suc(Zero)) (Suc(Zero))", plus (Suc(Zero)) (Suc(Zero)), Suc(Suc(Zero)));
val _ = checkNat ("plus Zero Zero", plus Zero Zero, Zero);
val _ = checkNat ("plus Zero one", plus Zero one, one);
val _ = checkNat ("plus one Zero", plus one Zero, one);
val _ = checkNat ("plus two three", plus two three, five);
val _ = checkNat ("plus three two", plus three two, five);
val _ = checkNat ("plus (plus one two) three", plus (plus one two) three, six);
val _ = checkInt ("natint(plus (intnat 4) (intnat 5))", natint(plus (intnat 4) (intnat 5)), 9);

val _ = section "times (slide 46)";
val _ = checkNat ("times (Suc(Zero)) (Suc(Zero))", times (Suc(Zero)) (Suc(Zero)), Suc(Zero));
val _ = checkNat ("times Zero Zero", times Zero Zero, Zero);
val _ = checkNat ("times Zero three", times Zero three, Zero);
val _ = checkNat ("times three Zero", times three Zero, Zero);
val _ = checkNat ("times one three", times one three, three);
val _ = checkNat ("times three one", times three one, three);
val _ = checkNat ("times two three", times two three, six);
val _ = checkNat ("times three two", times three two, six);
val _ = checkInt ("natint(times (intnat 4) (intnat 5))", natint(times (intnat 4) (intnat 5)), 20);

val _ = section "natint (slide 47)";
val _ = checkInt ("natint(Suc(Suc(Suc(Zero))))", natint(Suc(Suc(Suc(Zero)))), 3);
val _ = checkInt ("natint(Zero)", natint(Zero), 0);
val _ = checkInt ("natint(Suc(Zero))", natint(Suc(Zero)), 1);
val _ = checkInt ("natint(six)", natint(six), 6);
val _ = checkInt ("natint(intnat(10))", natint(intnat(10)), 10);

val _ = section "intnat (slide 47)";
val _ = checkNat ("intnat(3)", intnat(3), Suc(Suc(Suc(Zero))));
val _ = checkNat ("intnat(0)", intnat(0), Zero);
val _ = checkNat ("intnat(1)", intnat(1), Suc(Zero));
val _ = checkNat ("intnat(6)", intnat(6), six);
val _ = checkNat ("intnat(natint(two))", intnat(natint(two)), two);
(* not called with a negative number: the pattern 0 is never reached *)
