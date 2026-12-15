(* Tests for 07_binary_trees.sml (slides 48 to 55).
   Run from the sml folder:  sml tests/test_07_binary_trees.sml *)
use "tests/check.sml";
use "07_binary_trees.sml";

(* prints a tree of ints the way it is typed *)
fun showTree btempty = "btempty"
  | showTree (bt(v,l,r)) =
    "bt(" ^ Int.toString v ^ "," ^ showTree l ^ "," ^ showTree r ^ ")";
val checkTree = check showTree;

val emptyInts : int BinaryTree = btempty;

val _ = section "lookup (slide 49)";
val _ = checkBool ("lookup(Tree,6)", lookup(Tree,6), true);
val _ = checkBool ("lookup(Tree,1)", lookup(Tree,1), false);
val _ = checkBool ("lookup(Tree,9)", lookup(Tree,9), false);
val _ = checkBool ("lookup(Tree,8)", lookup(Tree,8), true);
val _ = checkBool ("lookup(btempty,6)", lookup(btempty,6), false);
(* the root, the inner nodes and the deepest leaf *)
val _ = checkBool ("lookup(Tree,2)", lookup(Tree,2), true);
val _ = checkBool ("lookup(Tree,3)", lookup(Tree,3), true);
val _ = checkBool ("lookup(Tree,7)", lookup(Tree,7), true);
val _ = checkBool ("lookup(Tree,5)", lookup(Tree,5), true);
(* keys that are not in the tree: between two keys, 0, negative *)
val _ = checkBool ("lookup(Tree,4)", lookup(Tree,4), false);
val _ = checkBool ("lookup(Tree,0)", lookup(Tree,0), false);
val _ = checkBool ("lookup(Tree,~1)", lookup(Tree,~1), false);
val _ = checkBool ("lookup(Tree1,3)", lookup(Tree1,3), true);
val _ = checkBool ("lookup(Tree1,4)", lookup(Tree1,4), false);
val _ = checkBool ("lookup(Tree2,1)", lookup(Tree2,1), true);
val _ = checkBool ("lookup(Tree2,5)", lookup(Tree2,5), true);
val _ = checkBool ("lookup(Tree2,2)", lookup(Tree2,2), false);
val _ = checkBool ("lookup(Tree3,4)", lookup(Tree3,4), true);
val _ = checkBool ("lookup(Tree3,7)", lookup(Tree3,7), true);
val _ = checkBool ("lookup(Tree3,12)", lookup(Tree3,12), true);
val _ = checkBool ("lookup(Tree3,10)", lookup(Tree3,10), false);

val _ = section "inorder (slide 50)";
val _ = checkStringList ("inorder(Expression)", inorder(Expression),
                         ["2","+","5","*","3","*","4","+","1","*","6"]);
val _ = checkIntList ("inorder(btempty)", inorder(emptyInts), []);
val _ = checkIntList ("inorder(Tree)", inorder(Tree), [2,3,5,6,7,8]);
val _ = checkIntList ("inorder(Tree1)", inorder(Tree1), [3]);
val _ = checkIntList ("inorder(Tree2)", inorder(Tree2), [1,5]);
val _ = checkIntList ("inorder(Tree3)", inorder(Tree3), [4,7,12]);
val _ = checkStringList ("inorder(Tree4)", inorder(Tree4),
                         ["7","-","a","/","5","*","a","+","b","exp","3"]);

val _ = section "preorder (slide 50)";
val _ = checkStringList ("preorder(Expression)", preorder(Expression),
                         ["+","*","+","2","5","*","3","4","*","1","6"]);
val _ = checkIntList ("preorder(btempty)", preorder(emptyInts), []);
val _ = checkIntList ("preorder(Tree)", preorder(Tree), [2,3,7,6,5,8]);
val _ = checkIntList ("preorder(Tree1)", preorder(Tree1), [3]);
val _ = checkIntList ("preorder(Tree2)", preorder(Tree2), [5,1]);
val _ = checkIntList ("preorder(Tree3)", preorder(Tree3), [7,4,12]);
val _ = checkStringList ("preorder(Tree4)", preorder(Tree4),
                         ["*","/","-","7","a","5","exp","+","a","b","3"]);

val _ = section "postorder (slide 50)";
val _ = checkStringList ("postorder(Expression)", postorder(Expression),
                         ["2","5","+","3","4","*","*","1","6","*","+"]);
val _ = checkIntList ("postorder(btempty)", postorder(emptyInts), []);
val _ = checkIntList ("postorder(Tree)", postorder(Tree), [5,6,8,7,3,2]);
val _ = checkIntList ("postorder(Tree1)", postorder(Tree1), [3]);
val _ = checkIntList ("postorder(Tree2)", postorder(Tree2), [1,5]);
val _ = checkIntList ("postorder(Tree3)", postorder(Tree3), [4,12,7]);
val _ = checkStringList ("postorder(Tree4)", postorder(Tree4),
                         ["7","a","-","5","/","a","b","+","3","exp","*"]);

val _ = section "left_subtree (slide 53)";
val _ = checkTree ("left_subtree(btempty)", left_subtree(emptyInts), btempty);
val _ = checkTree ("left_subtree(Tree1)", left_subtree(Tree1), btempty);
val _ = checkTree ("left_subtree(Tree2)", left_subtree(Tree2), bt(1,btempty,btempty));
val _ = checkTree ("left_subtree(Tree3)", left_subtree(Tree3), bt(4,btempty,btempty));
val _ = checkTree ("left_subtree(Tree)", left_subtree(Tree), btempty);
val _ = checkTree ("left_subtree(left_subtree(Tree3))", left_subtree(left_subtree(Tree3)), btempty);

val _ = section "right_subtree (slide 53)";
val _ = checkTree ("right_subtree(btempty)", right_subtree(emptyInts), btempty);
val _ = checkTree ("right_subtree(Tree1)", right_subtree(Tree1), btempty);
val _ = checkTree ("right_subtree(Tree2)", right_subtree(Tree2), btempty);
val _ = checkTree ("right_subtree(Tree3)", right_subtree(Tree3), bt(12,btempty,btempty));
val _ = checkTree ("right_subtree(right_subtree(Tree))", right_subtree(right_subtree(Tree)),
                   bt(7,bt(6,bt(5,btempty,btempty),btempty),bt(8,btempty,btempty)));
val _ = checkTree ("bt(label(Tree3),left_subtree(Tree3),right_subtree(Tree3))",
                   bt(label(Tree3),left_subtree(Tree3),right_subtree(Tree3)), Tree3);

val _ = section "label (slide 53)";
val _ = checkInt ("label(Tree)", label(Tree), 2);
val _ = checkInt ("label(Tree1)", label(Tree1), 3);
val _ = checkInt ("label(Tree2)", label(Tree2), 5);
val _ = checkInt ("label(Tree3)", label(Tree3), 7);
val _ = checkString ("label(Tree4)", label(Tree4), "*");
val _ = checkString ("label(Expression)", label(Expression), "+");
val _ = checkInt ("label(left_subtree(Tree3))", label(left_subtree(Tree3)), 4);
val _ = checkInt ("label(right_subtree(Tree))", label(right_subtree(Tree)), 3);
(* the empty tree has no label: the exception of the slide is raised *)
val _ = checkString ("label(btempty)",
                     (Int.toString (label(emptyInts))
                      handle label_has_nil_argument => "raised label_has_nil_argument"),
                     "raised label_has_nil_argument");
val _ = checkString ("label(left_subtree(Tree1))",
                     (Int.toString (label(left_subtree(Tree1)))
                      handle label_has_nil_argument => "raised label_has_nil_argument"),
                     "raised label_has_nil_argument");
