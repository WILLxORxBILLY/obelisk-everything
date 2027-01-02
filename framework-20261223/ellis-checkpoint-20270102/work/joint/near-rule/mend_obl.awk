# makes G2.obl : awk -f mend_obl.awk > G2.obl
function on(a,b){M[a,b]=1;M[b,a]=1}
BEGIN{n=split("e1 e2 e4 m1 m2 m4 p1 p2 q p4",N," ");for(i=1;i<=n;i++)I[N[i]]=i
on(I["p1"],I["e1"]);on(I["p1"],I["m1"]);on(I["p2"],I["e2"]);on(I["p2"],I["m2"]);on(I["p4"],I["e4"]);on(I["p4"],I["m4"]);on(I["q"],I["e1"]);on(I["q"],I["e2"])
print "# G2. Each old link mends itself, in bits. e1 and e2: the bends of two old links that meet at the old place q. e4: the bend of an old link far away. p1, p2, p4: a new place on each. m1, m2, m4: the patch of each."
print "# A new place reads the bend on its own link, and it reads the patch of that link. The old place reads the bends of both its links."
print "# 1: as told, the new places miss. 2: with the patches no place misses, for at q the two bends are nothing together: the old law. 3: with one bend only the old law fails at q, and no patch takes that away. 4: what is told far away is not read here. 5: it is read there."
print "model Mend {";s="  port [";for(i=1;i<=n;i++)s=s (i>1?", ":"") N[i];print s "]";print "  compare = [";for(i=1;i<=n;i++){s="    [";for(j=1;j<=n;j++)s=s (j>1?",":"") (M[i,j]+0);print s "]" (i<n?",":"")};print "  ]";print "}"
print "case here = [p1, p2, q]";print "case there = [p4]";print "read none = [0, 0, 0]";print "read none4 = [0]"
print "read a1 = compare(other(e1, e2), here)";print "refute force(none, 0, a1, 0)"
print "read a2 = compare(other(other(e1, e2), other(m1, m2)), here)";print "prove force(none, 0, a2, 0)"
print "read a3 = compare(other(e1, m1), here)";print "refute force(none, 0, a3, 0)"
print "read a4 = other(compare(other(other(other(e1, e2), other(m1, m2)), e4), here), compare(other(other(e1, e2), other(m1, m2)), here))";print "prove force(none, 0, a4, 0)"
print "read a5 = compare(other(other(other(e1, e2), other(m1, m2)), e4), there)";print "refute force(none4, 0, a5, 0)"}
