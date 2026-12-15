(* slide40_reverse1_as_written.sml, slide 40: reverse1 as on the slide still
   refuses a list of reals. The call at the end is mine. *)
fun reverse(L) =
if L = nil then nil
else reverse(tl(L)) @ [hd(L)];

fun reverse1(nil) = nil
| reverse1(x::L) = reverse(L) @ [x];

reverse1 [1.0, 2.0, 3.0];
