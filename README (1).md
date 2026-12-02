# Standard ML (SML) – Functional Programming

## Overview

This repository contains Standard ML (SML) programming examples based on functional programming lecture slides. It covers fundamental SML syntax, recursive functions, list processing, pattern matching, higher-order functions, curried functions, user-defined datatypes, and binary trees.

The examples are organized by topic for learning, practice, and review. Each source file includes function definitions, expressions, or example test calls.

## Repository Contents

| Part | File | Description |
| --- | --- | --- |
| 1 | [Basic SML.sml](Basic%20SML.sml) | Basic syntax, expressions, data types, value bindings, and function definitions. |
| 2 | [Recursive functions.sml](Recursive%20functions.sml) | Recursive factorial and greatest common divisor (GCD) functions. |
| 3 | [Tuples and lists.sml](Tuples%20and%20lists.sml) | Tuples, list operations, `hd`, `tl`, `::`, and list equality. |
| 4 | [List processing functions.sml](List%20processing%20functions.sml) | List concatenation, length, doubling elements, reversal, and equality operators. |
| 5 | [Pattern matching.sml](Pattern%20matching.sml) | Pattern matching in recursive factorial and list reversal functions. |
| 6 | [Higher-order functions.sml](Higher-order%20functions.sml) | Passing functions as arguments, custom `apply`, and built-in `map`. |
| 7 | [Curried functions.sml](Curried%20functions.sml) | Exponentiation, currying, and partial function application. |
| 8 | [Datatypes.sml](Datatypes.sml) | Natural number datatypes, constructors, addition, multiplication, and type conversion. |
| 9 | [Binary trees.sml](Binary%20trees.sml) | Binary tree construction and binary search tree lookup. |
| 10 | [Tree traversal.sml](Tree%20traversal.sml) | Inorder, preorder, and postorder traversal of binary trees and expression trees. |
| 11 | [Binary tree processing.sml](Binary%20tree%20processing.sml) | Subtree access, node labels, exception handling, lookup, and tree traversal. |

## How to Run

### Option 1: SOSML (Online)

1. Open [SOSML](https://sosml.org/).
2. Open one of the `.sml` files in this repository.
3. Copy the source code into the SOSML editor.
4. Run the code and review the results and inferred types.

No local installation is required for this option.

### Option 2: Standard ML of New Jersey (Local)

With [SML/NJ](https://www.smlnj.org/) installed, open a terminal in the repository directory and start the interpreter:

```bash
sml
```

Load a source file:

```sml
use "Recursive functions.sml";
```

You can replace the filename with any of the source files listed above.

## Example Code

### Recursive Factorial

```sml
fun factorial(x) =
    if x=0 then 1
    else x*factorial(x-1);

factorial(5);
```

Expected result: `120`

### Pattern Matching

```sml
fun reverse(nil) = nil
  | reverse(x::xs) = reverse(xs) @ [x];

reverse[1,2,3];
```

Expected result: `[3,2,1]`

### Curried Functions

```sml
fun exp1 x 0 = 1
  | exp1 x y = x * exp1 x (y-1);

exp1 2 3;
```

Expected result: `8`

### Binary Tree Traversal

After loading `Tree traversal.sml`:

```sml
inorder(Tree);
preorder(Tree);
postorder(Tree);
```

| Traversal | Order | Expected result |
| --- | --- | --- |
| Inorder | Left → Root → Right | `[2,3,5,6,7,8]` |
| Preorder | Root → Left → Right | `[2,3,7,6,5,8]` |
| Postorder | Left → Right → Root | `[5,6,8,7,3,2]` |

## Learning Objectives

- Understand functional programming and SML syntax.
- Use recursion to solve computational problems.
- Work with tuples, lists, and polymorphic functions.
- Apply pattern matching, higher-order functions, and currying.
- Define custom recursive datatypes.
- Construct, search, and traverse binary trees.
- Understand type inference and basic exception handling.

## Notes

- Run each file independently in a fresh interpreter session to avoid conflicts between repeated function and datatype definitions.
- The binary tree files include their own `BinaryTree` datatype declaration. Do not redefine that datatype between creating a tree and using functions that operate on it.
- The factorial, exponentiation, and integer-to-natural-number examples assume nonnegative integer inputs. The GCD example assumes positive integers.
- Output formatting and warnings may vary between SML interpreters.
- If an interpreter reports an unexpected character at the beginning of a file, save it as UTF-8 without a byte order mark (BOM).

## References

- Course lecture slides: Functional Programming / SML
- [SOSML – Online Standard ML Interpreter](https://sosml.org/)
- [Standard ML of New Jersey](https://www.smlnj.org/)
- [Standard ML Basis Library](https://smlfamily.github.io/Basis/)

## Purpose

This repository is intended for educational use, coursework practice, and revision of functional programming concepts.
