(* slide 40: "Can we use the function reverse to reverse a list of
   reals? No." The definition is the one on the slide. The call on a
   list of reals is added to show the error. *)
fun reverse(L) =
if L = nil then nil
else reverse(tl(L)) @ [hd(L)];

reverse [1.0, 2.0, 3.0];
