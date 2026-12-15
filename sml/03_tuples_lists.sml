(* 03_tuples_lists.sml: slides 22 to 36 *)

(* slide 22: tuples *)
val t1 = (1,2,3);
val t2 = (4,(5.0,6));
val t3 = (7,8.0,"nine");

(* slide 23: components of a tuple *)
#1(t1);
#1(t2);
#2(t2);
#2(#2(t2));
#3(t3);

(* slide 23: #4(t3); is an error, see errors/slide23_tuple_4th.sml *)

(* slide 24: lists *)
[1,2,3];
[true,false, true];
[[1,2,3],[4,5],[6]];

(* slide 24: [1,[2]]; is an error, see errors/slide24_mixed_list.sml *)

(* slides 24 and 25: the empty list *)
[];
nil;

(* slide 26: hd and tl *)
hd[1,2,3];
hd[[1,2],[3]];
tl[1,2,3];
tl[[1,2],[3]];

(* slide 27: types of hd and tl *)
hd;
tl;

(* slide 28: cons *)
5::[];
1::[2,3];
[1,2]::[[3],[4,5,6,7]];

(* slide 28: [1]::[2,3]; is an error, see errors/slide28_cons.sml *)

(* slide 28: comparing lists *)
[1,2,3]=[1,2,3];
[1,2]=[2,1];
tl[1] = [];

(* slide 30: a list is [] or x::y *)
[1,2,3]=1::[2,3];

(* slide 31: concat *)
fun concat(x,y) = if x=[] then y
        else hd(x)::concat(tl(x),y);

(* slide 29: calls of concat (shown before the definition on the slides) *)
concat([1,2],[3]);
concat([],[1,2]);
concat([1,2],[]);

(* slide 31: calls of concat *)
concat([1,2],[3,4,5]);
concat([],[1,2]);
concat([1,2],[]);

(* slide 32: gives the warning shown on the slide *)
concat([],[]);

(* slide 33: length *)
fun length(L) =
    if (L=nil) then 0
    else 1+length(tl(L));
length[1,2,3];
length[[5],[4],[3],[2,1]];
length[];

(* slide 34: doubleall *)
fun doubleall(L) =
    if L=[] then []
    else (2*hd(L))::doubleall(tl(L));
doubleall[1,3,5,7];

(* slide 35: reverse with if/then/else *)
fun reverse(L) =
    if L = nil then nil
    else reverse(tl(L)) @ [hd(L)];
reverse [1,2,3];
reverse nil;

(* slide 36: equality operators *)
(1,2) = (2,3);
[1, 2] = [1, 2, 3];
[1, 2] <> [1, 2, 3];

(* slide 36: 1.2 = 1.2; is an error, see errors/slide36_real_equality.sml *)
