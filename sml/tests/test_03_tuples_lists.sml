(* Tests for 03_tuples_lists.sml (slides 22 to 36).
   Run from the sml folder:  sml tests/test_03_tuples_lists.sml *)
use "tests/check.sml";
use "03_tuples_lists.sml";

val _ = section "tuples (slides 22 and 23)";
val _ = checkInt ("#1(t1)", #1(t1), 1);
val _ = checkInt ("#2(t1)", #2(t1), 2);
val _ = checkInt ("#3(t1)", #3(t1), 3);
val _ = checkBool ("t1 = (1,2,3)", t1 = (1,2,3), true);
val _ = checkInt ("#1(t2)", #1(t2), 4);
(* #2(t2) is (5.0,6) : real * int. It has a real in it, so it cannot
   be compared with =. Its two parts are checked one by one. *)
val _ = checkReal ("#1(#2(t2))", #1(#2(t2)), 5.0);
val _ = checkInt ("#2(#2(t2))", #2(#2(t2)), 6);
val _ = checkInt ("#1(t3)", #1(t3), 7);
val _ = checkReal ("#2(t3)", #2(t3), 8.0);
val _ = checkString ("#3(t3)", #3(t3), "nine");

val _ = section "hd (slide 26)";
val _ = checkInt ("hd[1,2,3]", hd[1,2,3], 1);
val _ = checkIntList ("hd[[1,2],[3]]", hd[[1,2],[3]], [1,2]);
val _ = checkInt ("hd[7]", hd[7], 7);
val _ = checkString ("hd[]",
                     (Int.toString (hd []) handle Empty => "raised Empty"),
                     "raised Empty");

val _ = section "tl (slide 26)";
val _ = checkIntList ("tl[1,2,3]", tl[1,2,3], [2,3]);
val _ = checkIntListList ("tl[[1,2],[3]]", tl[[1,2],[3]], [[3]]);
val _ = checkIntList ("tl[7]", tl[7], []);
val _ = checkString ("tl[]",
                     ((tl ([] : int list); "no exception") handle Empty => "raised Empty"),
                     "raised Empty");

val _ = section ":: (slide 28)";
val _ = checkIntList ("5::[]", 5::[], [5]);
val _ = checkIntList ("1::[2,3]", 1::[2,3], [1,2,3]);
val _ = checkIntListList ("[1,2]::[[3],[4,5,6,7]]", [1,2]::[[3],[4,5,6,7]], [[1,2],[3],[4,5,6,7]]);
val _ = checkIntList ("1::2::3::nil", 1::2::3::nil, [1,2,3]);
val _ = checkIntList ("hd[1,2,3]::tl[1,2,3]", hd[1,2,3]::tl[1,2,3], [1,2,3]);

val _ = section "equality of lists and tuples (slides 28, 30 and 36)";
val _ = checkBool ("[1,2,3]=[1,2,3]", [1,2,3]=[1,2,3], true);
val _ = checkBool ("[1,2]=[2,1]", [1,2]=[2,1], false);
val _ = checkBool ("tl[1] = []", tl[1] = [], true);
val _ = checkBool ("[1,2,3]=1::[2,3]", [1,2,3]=1::[2,3], true);
val _ = checkBool ("([]:int list) = nil", ([]:int list) = nil, true);
val _ = checkBool ("(1,2) = (2,3)", (1,2) = (2,3), false);
val _ = checkBool ("(1,2) = (1,2)", (1,2) = (1,2), true);
val _ = checkBool ("[1, 2] = [1, 2, 3]", [1, 2] = [1, 2, 3], false);
val _ = checkBool ("[1, 2] <> [1, 2, 3]", [1, 2] <> [1, 2, 3], true);
val _ = checkBool ("[1, 2] <> [1, 2]", [1, 2] <> [1, 2], false);
(* 1.2 = 1.2 is a type error (errors/slide36_real_equality.sml).
   Reals are compared with Real.== *)
val _ = checkBool ("Real.==(1.2, 1.2)", Real.==(1.2, 1.2), true);

val _ = section "concat (slides 29, 31 and 32)";
val _ = checkIntList ("concat([1,2],[3])", concat([1,2],[3]), [1,2,3]);
val _ = checkIntList ("concat([],[1,2])", concat([],[1,2]), [1,2]);
val _ = checkIntList ("concat([1,2],[])", concat([1,2],[]), [1,2]);
val _ = checkIntList ("concat([1,2],[3,4,5])", concat([1,2],[3,4,5]), [1,2,3,4,5]);
val _ = checkIntList ("concat([],[])", concat([],[]), []);
val _ = checkIntList ("concat([1],[2])", concat([1],[2]), [1,2]);
val _ = checkIntList ("concat([1],[])", concat([1],[]), [1]);
val _ = checkIntList ("concat([~1],[~2,0])", concat([~1],[~2,0]), [~1,~2,0]);
val _ = checkStringList ("concat([\"a\",\"b\"],[\"c\"])", concat(["a","b"],["c"]), ["a","b","c"]);
val _ = checkIntListList ("concat([[1],[2]],[[3,4]])", concat([[1],[2]],[[3,4]]), [[1],[2],[3,4]]);
(* slide 32: concat does the same as the built-in @ *)
val _ = checkIntList ("concat([1,2,3],[4,5,6]) against @", concat([1,2,3],[4,5,6]), [1,2,3] @ [4,5,6]);
val _ = checkIntList ("concat(concat([1],[2]),[3])", concat(concat([1],[2]),[3]), [1,2,3]);
val _ = checkIntList ("concat([1],concat([2],[3]))", concat([1],concat([2],[3])), [1,2,3]);

val _ = section "length (slide 33)";
val _ = checkInt ("length[1,2,3]", length[1,2,3], 3);
val _ = checkInt ("length[[5],[4],[3],[2,1]]", length[[5],[4],[3],[2,1]], 4);
val _ = checkInt ("length[]", length[], 0);
val _ = checkInt ("length[7]", length[7], 1);
val _ = checkInt ("length[\"a\",\"b\"]", length["a","b"], 2);
val _ = checkInt ("length[true]", length[true], 1);
(* a list that holds two empty lists has length 2 *)
val _ = checkInt ("length[[],[]]", length[[] : int list,[]], 2);
val _ = checkInt ("length(concat([1,2],[3,4,5]))", length(concat([1,2],[3,4,5])), 5);
val _ = checkInt ("length(tl[1,2,3])", length(tl[1,2,3]), 2);

val _ = section "doubleall (slide 34)";
val _ = checkIntList ("doubleall[1,3,5,7]", doubleall[1,3,5,7], [2,6,10,14]);
val _ = checkIntList ("doubleall[]", doubleall[], []);
val _ = checkIntList ("doubleall[0]", doubleall[0], [0]);
val _ = checkIntList ("doubleall[1]", doubleall[1], [2]);
val _ = checkIntList ("doubleall[~3,4]", doubleall[~3,4], [~6,8]);
val _ = checkIntList ("doubleall(doubleall[1,2])", doubleall(doubleall[1,2]), [4,8]);
val _ = checkInt ("length(doubleall[1,3,5,7])", length(doubleall[1,3,5,7]), 4);

val _ = section "reverse, if/then/else version (slide 35)";
val _ = checkIntList ("reverse [1,2,3]", reverse [1,2,3], [3,2,1]);
val _ = checkIntList ("reverse nil", reverse nil, []);
val _ = checkIntList ("reverse [1]", reverse [1], [1]);
val _ = checkIntList ("reverse [1,2]", reverse [1,2], [2,1]);
val _ = checkIntList ("reverse [1,2,1]", reverse [1,2,1], [1,2,1]);
val _ = checkIntList ("reverse [~1,0,1]", reverse [~1,0,1], [1,0,~1]);
val _ = checkStringList ("reverse [\"a\",\"b\",\"c\"]", reverse ["a","b","c"], ["c","b","a"]);
val _ = checkBoolList ("reverse [true,false]", reverse [true,false], [false,true]);
val _ = checkIntListList ("reverse [[1,2],[3]]", reverse [[1,2],[3]], [[3],[1,2]]);
val _ = checkIntList ("reverse (reverse [1,2,3,4])", reverse (reverse [1,2,3,4]), [1,2,3,4]);
(* a list of reals is refused by this version:
   errors/slide40_reverse_reals.sml *)
