(* 07_binary_trees.sml
   SML slides 48 to 55: binary trees, lookup, the three traversals,
   and the "SML code" listing at the end of the slides.
   Run:  sml 07_binary_trees.sml *)

(* slide 48: a tree is empty or a value with a left and a right subtree *)
datatype 'a BinaryTree = btempty |
 bt of 'a * 'a BinaryTree * 'a BinaryTree ;

(* slide 48 *)
val Tree = bt(2,btempty,
              bt(3,btempty,
                   bt(7,bt(6,bt(5,btempty,btempty),
                             btempty),
                        bt(8,btempty,btempty))
              )
           );

(* slide 49: lookup in a binary search tree.
   slide type  int BinaryTree * int -> bool *)
fun lookup (btempty,_) = false
|   lookup(bt(root:int,left,right),x:int) =
     if (x = root) then true
     else (if (x <= root) then lookup(left,x)
          else lookup(right,x) );

lookup(Tree,6);          (* val it = true : bool *)
lookup(Tree,1);          (* val it = false : bool *)
lookup(Tree,9);          (* val it = false : bool *)
lookup(Tree,8);          (* val it = true : bool *)
lookup(btempty,6);       (* val it = false : bool *)

(* slide 50: only the order of the recursive calls changes *)
fun inorder (btempty) = []
|  inorder(bt(root:'a,left,right)) =
inorder(left) @ (root ::  inorder(right));

fun preorder (btempty) = []
|  preorder(bt(root:'a,left,right)) =
root ::  (preorder(left) @ preorder(right));

fun postorder (btempty) = []
|  postorder(bt(root:'a,left,right)) =
(postorder(left) @ postorder(right)) @ (root ::
[]);

(* slide 51: the tree of (2+5)*(3*4) + 1*6 *)
val Expression =
bt("+",
   bt("*",
       bt("+",
           bt("2",btempty,btempty),
           bt("5",btempty,btempty) ),
       bt("*",
           bt("3",btempty,btempty),
           bt("4",btempty,btempty) ) ),
    bt("*",
       bt("1",btempty,btempty),
       bt("6",btempty,btempty) ) );

(* slides 51 and 52 *)
inorder(Expression);     (* ["2","+","5","*","3","*","4","+","1","*","6"] *)
preorder(Expression);    (* ["+","*","+","2","5","*","3","4","*","1","6"] *)
postorder(Expression);   (* ["2","5","+","3","4","*","*","1","6","*","+"] *)


(* slides 53 to 55: the "SML code" listing *)

(* Binary tree processing *)

(* slide 53 repeats the datatype of slide 48:

   datatype 'a BinaryTree = btempty |
   bt of 'a * 'a BinaryTree * 'a BinaryTree ;

   Not declared a second time: that would make a new type, and lookup
   and the traversals above would not accept the trees built below. *)

fun left_subtree btempty = btempty
| left_subtree(bt(_,left,_)) = left;

fun right_subtree btempty = btempty
| right_subtree(bt(_,_,right)) = right;

exception label_has_nil_argument;

fun label btempty = raise label_has_nil_argument
| label(bt(value,_,_)) = value;


(* Sample binary trees *)

val Tree = bt(2,btempty,
bt(3,btempty,
bt(7,bt(6,bt(5,btempty,btempty),
btempty),
bt(8,btempty,btempty))
)
);

(* slide 54 *)
val Tree1 = bt(3,btempty,btempty);

val Tree2 = bt(5,bt(1,btempty,btempty),btempty);

val Tree3 = bt(7,bt(4,btempty,btempty),
bt(12,btempty,btempty));

val Tree4 = bt("*",
bt("/",
bt("-",bt("7",btempty,btempty),
bt("a",btempty,btempty) ),
bt("5",btempty,btempty) ),
bt("exp",
bt("+",bt("a",btempty,btempty),
bt("b",btempty,btempty) ),
bt("3",btempty,btempty) ));

val Expression = bt("+",
bt("*",
bt("+",
bt("2",btempty,btempty),
bt("5",btempty,btempty) ),
bt("*",
bt("3",btempty,btempty),
bt("4",btempty,btempty) ) ),
bt("*",
bt("1",btempty,btempty),
bt("6",btempty,btempty) ) );

(* slides 54 and 55 *)
lookup(Tree,6);
lookup(Tree,1);
lookup(Tree,8);
lookup(Tree,9);
lookup(btempty,6);
inorder(Tree);
preorder(Tree);
postorder(Tree);
inorder(Expression);
preorder(Expression);
postorder(Expression);
