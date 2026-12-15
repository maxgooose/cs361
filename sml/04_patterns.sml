(* 04_patterns.sml
   SML slides 38 to 40: function definition by patterns, pattern
   matching and equality types.
   Run:  sml 04_patterns.sml
   Slide 38 defines reverse again with a different definition than
   slide 35. The slide 35 version stays in 03_tuples_lists.sml and the
   pattern version is here, so both keep the name of the slides. *)

(* slide 38: reverse by patterns. slide type  'a list -> 'a list
   No = is used, so the element type does not have to be an equality
   type any more. *)
fun reverse(nil) = nil
|   reverse(x::xs) = reverse(xs) @ [x];

(* slide 39: factorial by patterns. slide type  int -> int *)
fun fact(0) = 1
|   fact(n) = n*fact(n-1);

(* slide 40 first repeats the if/then/else reverse of slide 35:

   fun reverse(L) =
   if L = nil then nil
   else reverse(tl(L)) @ [hd(L)];

   It is already in 03_tuples_lists.sml (type ''a list -> ''a list).
   It is not loaded again here because it would replace the pattern
   version of slide 38. The slide says it cannot reverse a list of
   reals; that is run in errors/slide40_reverse_reals.sml. *)

(* slide 40, as written:

   fun reverse1(nil) = nil
   | reverse1(x::L) = reverse(L) @ [x];

   The second clause calls reverse, not reverse1. With the reverse of
   slide 40 in scope SML gives it the type ''a list -> ''a list, not
   'a list -> 'a list as on the slide, and it still refuses a list of
   reals (errors/slide40_reverse1_as_written.sml).
   Corrected: the recursive call is to reverse1. *)
fun reverse1(nil) = nil
| reverse1(x::L) = reverse1(L) @ [x];
