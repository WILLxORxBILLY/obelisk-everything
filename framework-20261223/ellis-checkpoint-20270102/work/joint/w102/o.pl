s/print "# 13: no neighbour from nowhere: nothing of row 1 is other to anything of row 2\. a1, b1, m1, c1 and d1 together against the five of row 2\."/print "# 13 to 17: no neighbour from nowhere: a1, b1, m1, c1 and d1 are each silent to all five of row 2."/ or die 1;
s/# 14: it is not so that x1 is silent to y1 y2\. 15: it is not so/# 18: it is not so that x1 is silent to y1 y2. 19: it is not so/ or die 2;
s/print "case row1 = \[a1, b1, m1, c1, d1\]"; //; s/print "read many = .*?"\n/print "read five = [0, 0, 0, 0, 0]"\n/ or die 3;
s/n0\+\+; print "read q" n0 " = compare\(row1, row2\)"; print "prove force\(many, 0, q" n0 ", 0\)"/for (i = 1; i <= 5; i++) { n0++; print "read q" n0 " = compare(" P[i] ", row2)"; print "prove force(five, 0, q" n0 ", 0)" }/ or die 4;
