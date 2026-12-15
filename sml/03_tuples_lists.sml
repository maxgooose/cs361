(* 03_tuples_lists.sml
   SML slides 22 to 36: tuples, lists, operations on lists, list
   functions written with if/then/else, equality operators.
   Run:  sml 03_tuples_lists.sml
   concat and length replace the built-in functions of the same name
   while this file is loaded. *)

(* slide 22: tuples *)
val t1 = (1,2,3);        (* int * int * int *)
val t2 = (4,(5.0,6));    (* int * (real * int) *)
val t3 = (7,8.0,"nine"); (* int * real * string *)

(* slide 23: components of a tuple *)
#1(t1);                  (* val it = 1 : int *)
#1(t2);                  (* val it = 4 : int *)
#2(t2);                  (* val it = (5.0,6) : real * int *)
#2(#2(t2));              (* val it = 6 : int *)
#3(t3);                  (* val it = "nine" : string *)

(* slide 23:
   #4(t3);
   Error on purpose (t3 has only 3 components).
   Run in errors/slide23_tuple_4th.sml. *)

(* slide 24: lists *)
[1,2,3];                 (* int list *)
[true,false, true];      (* bool list *)
[[1,2,3],[4,5],[6]];     (* int list list *)

(* slide 24:
   [1,[2]];
   Error on purpose (elements of different types).
   Run in errors/slide24_mixed_list.sml. *)

(* slides 24 and 25: the empty list *)
[];                      (* val it = [] : 'a list *)
nil;                     (* val it = [] : 'a list *)

(* slide 26: hd and tl *)
hd[1,2,3];               (* val it = 1 : int *)
hd[[1,2],[3]];           (* val it = [1,2] : int list *)
tl[1,2,3];               (* val it = [2,3] : int list *)
tl[[1,2],[3]];           (* val it = [[3]] : int list list *)

(* slide 27: their types *)
hd;                      (* val it = fn : 'a list -> 'a *)
tl;                      (* val it = fn : 'a list -> 'a list *)

(* slide 28: cons *)
5::[];                   (* val it = [5] : int list *)
1::[2,3];                (* val it = [1,2,3] : int list *)
[1,2]::[[3],[4,5,6,7]];  (* val it = [[1,2],[3],[4,5,6,7]] : int list list *)

(* slide 28:
   [1]::[2,3];
   Error on purpose ([1] is not an int).
   Run in errors/slide28_cons.sml. *)

(* slide 28: comparing lists *)
[1,2,3]=[1,2,3];         (* val it = true : bool *)
[1,2]=[2,1];             (* val it = false : bool *)
tl[1] = [];              (* val it = true : bool *)

(* slide 30: a list is [] or x::y *)
[1,2,3]=1::[2,3];        (* val it = true : bool *)

(* slide 31: concatenation of two lists.
   slide type  ''a list * ''a list -> ''a list *)
fun concat(x,y) = if x=[] then y
        else hd(x)::concat(tl(x),y);

(* slide 29: the slide shows these calls before concat is defined,
   so they are placed after the definition here *)
concat([1,2],[3]);       (* val it = [1,2,3] : int list *)
concat([],[1,2]);        (* val it = [1,2] : int list *)
concat([1,2],[]);        (* val it = [1,2] : int list *)

(* slide 31 *)
concat([1,2],[3,4,5]);   (* val it = [1,2,3,4,5] : int list *)
concat([],[1,2]);        (* val it = [1,2] : int list *)
concat([1,2],[]);        (* val it = [1,2] : int list *)

(* slide 32: gives the "type vars not generalized" warning of the slide *)
concat([],[]);           (* val it = [] : ?.X1 list *)

(* slide 33: length of a list. slide type  ''a list -> int *)
fun length(L) =
    if (L=nil) then 0
    else 1+length(tl(L));
length[1,2,3];               (* val it = 3 : int *)
length[[5],[4],[3],[2,1]];   (* val it = 4 : int *)
length[];                    (* val it = 0 : int *)

(* slide 34: doubles every element. slide type  int list -> int list *)
fun doubleall(L) =
    if L=[] then []
    else (2*hd(L))::doubleall(tl(L));
doubleall[1,3,5,7];      (* val it = [2,6,10,14] : int list *)

(* slide 35: reverse of a list, using @.
   slide type  ''a list -> ''a list
   The two quote marks come from L = nil: the elements must be of an
   equality type, so this version cannot reverse a list of reals. *)
fun reverse(L) =
    if L = nil then nil
    else reverse(tl(L)) @ [hd(L)];
reverse [1,2,3];         (* val it = [3,2,1] : int list *)
reverse nil;             (* same warning as slide 32, val it = [] : ?.X1 list *)

(* slide 36: equality operators *)
(1,2) = (2,3);           (* val it = false : bool *)
[1, 2] = [1, 2, 3];      (* val it = false : bool *)
[1, 2] <> [1, 2, 3];     (* val it = true : bool *)

(* slide 36:
   1.2 = 1.2;
   Error on purpose: real is not an equality type.
   Run in errors/slide36_real_equality.sml. *)
