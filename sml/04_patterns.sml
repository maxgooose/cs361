(* 04_patterns.sml: slides 38 to 40 *)

(* slide 38: reverse with patterns *)
fun reverse(nil) = nil
|   reverse(x::xs) = reverse(xs) @ [x];

(* slide 39: fact with patterns *)
fun fact(0) = 1
|   fact(n) = n*fact(n-1);

(* slide 40: shows the reverse of slide 35 again, it is in 03_tuples_lists.sml *)

(* slide 40: reverse1
   fun reverse1(nil) = nil
   | reverse1(x::L) = reverse(L) @ [x];
   changed reverse(L) to reverse1(L), the slide calls the other function *)
fun reverse1(nil) = nil
| reverse1(x::L) = reverse1(L) @ [x];
