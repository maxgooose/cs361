(* check.sml: prints one line per test, PASS or FAIL with the call,
   the result and the expected result *)

fun check show (call, got, expected) =
    print ((if got = expected then "PASS" else "FAIL") ^ " | " ^ call ^
           " | got " ^ show got ^ " | expected " ^ show expected ^ "\n");

fun showString s = "\"" ^ s ^ "\"";
fun showList show L = "[" ^ String.concatWith "," (map show L) ^ "]";

val checkInt         = check Int.toString;
val checkBool        = check Bool.toString;
val checkString      = check showString;
val checkIntList     = check (showList Int.toString);
val checkBoolList    = check (showList Bool.toString);
val checkStringList  = check (showList showString);
val checkIntListList = check (showList (showList Int.toString));

(* reals cannot be compared with =, so they pass if they are very close *)
fun showReal r = Real.fmt (StringCvt.FIX (SOME 6)) r;
fun checkReal (call, got, expected) =
    print ((if abs(got - expected) < 0.000001 then "PASS" else "FAIL") ^
           " | " ^ call ^ " | got " ^ showReal got ^
           " | expected " ^ showReal expected ^ "\n");

fun section name = print ("\n--- " ^ name ^ " ---\n");
