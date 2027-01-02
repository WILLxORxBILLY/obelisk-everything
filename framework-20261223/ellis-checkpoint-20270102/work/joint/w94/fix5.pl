s/\n  print "model Points \{".*?\n  print "case ca5[^\n]*\n/\n  print "read d26 = other(compare(l23, cl56), [1])"; print "refute force(one, 0, d26, 0)"\n/s or die 1;
s/port \[p0, p1, p2, p3, p4, x, r, d\]/port [p0, p1, p2, p3, p4, x, r, d, l12, l23, l34, l45, l56]/ or die 2;
s/split\("p0 p1 p2 p3 p4 x r d", P/split("p0 p1 p2 p3 p4 x r d l12 l23 l34 l45 l56", P/ or die 3;
s/p0-x p2-r p4-d"/p0-x p2-r p4-d l12-l23 l23-l34 l34-l45 l45-l56"/ or die 4;
s/case all = \[p0, p1, p2, p3, p4, x, r, d\]/case all = [p0, p1, p2, p3, p4, x, r, d, l12, l23, l34, l45, l56]/ or die 5;
s/read eight = \[0, 0, 0, 0, 0, 0, 0, 0\]/read every = [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]/ or die 6;
s/force\(eight,/force(every,/g;
s/# 26: links\. Points 1 to 6.*?a link has two ends\./# 26: links, a second piece of the start. Points 1 to 6, and the links 12, 23, 34, 45, 56, each other to the next. 12, 34 and 56 are silent to each other, and 23 is other to 12 and to 34. It is not so that it is other to 56: a link has two ends./ or die 7;
