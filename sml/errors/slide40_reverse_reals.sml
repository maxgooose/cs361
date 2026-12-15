(* slide40_reverse_reals.sml, slide 40: this reverse cannot take a list of reals.
   The call at the end is mine, to get the error. *)
fun reverse(L) =
if L = nil then nil
else reverse(tl(L)) @ [hd(L)];

reverse [1.0, 2.0, 3.0];
