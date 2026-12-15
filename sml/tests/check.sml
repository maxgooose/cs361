(* check.sml
   The small helpers used by every test file. One line is printed per
   test:
     PASS | what was called | got ... | expected ...
   or the same line starting with FAIL. *)

(* show turns a value into a string for printing.
   got and expected are compared with =, so they must be of an
   equality type. *)
fun check show (call, got, expected) =
    print ((if got = expected then "PASS" else "FAIL") ^ " | " ^ call ^
           " | got " ^ show got ^ " | expected " ^ show expected ^ "\n");

fun showString s = "\"" ^ s ^ "\"";
fun showList show L = "[" ^ String.concatWith "," (map show L) ^ "]";

(* check is curried: giving it only show makes one checker per type *)
val checkInt         = check Int.toString;
val checkBool        = check Bool.toString;
val checkString      = check showString;
val checkIntList     = check (showList Int.toString);
val checkBoolList    = check (showList Bool.toString);
val checkStringList  = check (showList showString);
val checkIntListList = check (showList (showList Int.toString));

(* real is not an equality type, so = cannot be used on reals.
   Two reals pass when they differ by less than 0.000001.
   They are printed with 6 digits after the point. *)
fun showReal r = Real.fmt (StringCvt.FIX (SOME 6)) r;
fun checkReal (call, got, expected) =
    print ((if abs(got - expected) < 0.000001 then "PASS" else "FAIL") ^
           " | " ^ call ^ " | got " ^ showReal got ^
           " | expected " ^ showReal expected ^ "\n");

(* heading printed before the tests of one function *)
fun section name = print ("\n--- " ^ name ^ " ---\n");
