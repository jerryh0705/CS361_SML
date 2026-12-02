datatype Nat = Zero | Suc of Nat;

Zero;
Suc(Zero);
Suc(Suc(Zero));
Suc(Suc(Suc(Zero)));

fun plus n Zero = n
  | plus n (Suc(p)) = Suc(plus n p);

plus (Suc(Zero)) (Suc(Zero));


fun times n Zero = Zero
  | times n (Suc(p)) = plus (times n p) n;

times (Suc(Zero)) (Suc(Zero));

times (Suc(Suc(Zero))) (Suc(Suc(Suc(Zero))));


fun natint Zero = 0
  | natint (Suc(n)) = natint(n) + 1;

natint(Suc(Suc(Suc(Zero))));


fun intnat 0 = Zero
  | intnat n = Suc(intnat(n-1));

intnat(3);

natint(plus (intnat 2) (intnat 3));
natint(times (intnat 2) (intnat 3));

