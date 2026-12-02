datatype 'a BinaryTree = btempty
  | bt of 'a * 'a BinaryTree * 'a BinaryTree;

val Tree =
    bt(2,btempty,
        bt(3,btempty,
            bt(7,
                bt(6,
                    bt(5,btempty,btempty),
                    btempty),
                bt(8,btempty,btempty))));


fun inorder(btempty) = []
  | inorder(bt(root:'a,left,right)) =
      inorder(left) @ (root :: inorder(right));

fun preorder(btempty) = []
  | preorder(bt(root:'a,left,right)) =
      root :: (preorder(left) @ preorder(right));

fun postorder(btempty) = []
  | postorder(bt(root:'a,left,right)) =
      (postorder(left) @ postorder(right)) @ (root :: []);


inorder(Tree);
preorder(Tree);
postorder(Tree);


val Expression =
    bt("+",
        bt("*",
            bt("+",
                bt("2",btempty,btempty),
                bt("5",btempty,btempty)),
            bt("*",
                bt("3",btempty,btempty),
                bt("4",btempty,btempty))),
        bt("*",
            bt("1",btempty,btempty),
            bt("6",btempty,btempty)));


inorder(Expression);
preorder(Expression);
postorder(Expression);