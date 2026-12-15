(* slide 40: reverse1 exactly as written, after the reverse of the
   same slide. The slide gives reverse1 the type 'a list -> 'a list.
   SML infers ''a list -> ''a list, because the second clause calls
   reverse and not reverse1. The call on a list of reals is added to
   show that it is still refused. *)
fun reverse(L) =
if L = nil then nil
else reverse(tl(L)) @ [hd(L)];

fun reverse1(nil) = nil
| reverse1(x::L) = reverse(L) @ [x];

reverse1 [1.0, 2.0, 3.0];
