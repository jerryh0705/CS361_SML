fun exp(x,0) = 1
  | exp(x,y) = x * exp(x,y-1);

exp(2,3);
exp(3,4);
exp(5,0);

fun exp1 x 0 = 1
  | exp1 x y = x * exp1 x (y-1);

exp1 2 3;
exp1 3 4;
exp1 5 0;

exp1 3;
exp1 10;

val power3 = exp1 3;
val power10 = exp1 10;

power3 2;
power3 3;
power10 2;
power10 3;

