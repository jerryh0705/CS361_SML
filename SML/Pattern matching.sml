fun reverse(nil) = nil
  | reverse(x::xs) = reverse(xs) @ [x];

reverse[1,2,3];
reverse[1.2,2.3,3.4];
reverse["a","b","c"];

fun fact(0) = 1
  | fact(n) = n*fact(n-1);

fact(0);
fact(5);
fact(10);

fun reverse(L) =
    if L=nil then nil
    else reverse(tl(L)) @ [hd(L)];

fun reverse1(nil) = nil
  | reverse1(x::L) = reverse1(L) @ [x];

reverse1[1.2,2.3,3.4];

