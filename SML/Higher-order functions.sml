fun apply(f,L) =
    if (L=[]) then []
    else f(hd(L))::(apply(f,tl(L)));

fun square(x) = (x:int)*x;

apply(square,[2,3,4]);

fun double(x) = 2*x;

apply(double,[1,3,5,7]);

map square [2,3,4];
map double [1,3,5,7];

