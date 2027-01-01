# makes G5.obl : awk -f core_obl.awk > G5.obl
function on(a,b){M[I[a],I[b]]=1;M[I[b],I[a]]=1}
BEGIN{n=split("a b x y r0 r1 r2 r3 r4",N," ");for(i=1;i<=n;i++)I[N[i]]=i
on("a","x");on("b","x");on("a","y");on("a","b");on("r0","r1");on("r1","r2");on("r2","r3");on("r3","r4")
print "# G5. What the core says of news. a, b: actors. x, y: two pieces of news. r0 to r4: a row of new things, each next to the next. What is kept from before the cut stands for r1, r2 and r3 together."
print "# 1 and 2: two pieces of news together come out as the sum of what comes out of each, after one turn and after two. 3: that is so for what is acted on, and not for what acts. 4: what is kept is other to the two new things at its borders, r0 and r4, and to its own two ends; the middle is silent. 5: so two acts make one thing from r0 and r4. 6: without what is kept, r0 and r4 are silent to each other."
print "model Core {";s="  port [";for(i=1;i<=n;i++)s=s (i>1?", ":"") N[i];print s "]";print "  compare = [";for(i=1;i<=n;i++){s="    [";for(j=1;j<=n;j++)s=s (j>1?",":"") (M[i,j]+0);print s "]" (i<n?",":"")};print "  ]";print "}"
print "case all = [a, b, x, y, r0, r1, r2, r3, r4]";print "case row = [r0, r1, r2, r3, r4]";print "read none = [0, 0, 0, 0, 0, 0, 0, 0, 0]";print "read none5 = [0, 0, 0, 0, 0]"
print "read d1 = compare(other(turn(a, other(x, y)), other(turn(a, x), turn(a, y))), all)";print "prove force(none, 0, d1, 0)"
print "read d2 = compare(other(turn(b, turn(a, other(x, y))), other(turn(b, turn(a, x)), turn(b, turn(a, y)))), all)";print "prove force(none, 0, d2, 0)"
print "read d3 = compare(other(turn(other(a, b), x), other(x, other(turn(a, x), turn(b, x)))), all)";print "refute force(none, 0, d3, 0)"
print "read w4 = [1, 1, 0, 1, 1]";print "read d4 = other(compare(other(r1, other(r2, r3)), row), w4)";print "prove force(none5, 0, d4, 0)"
print "read d5 = compare(other(produce(produce(r0, other(r1, other(r2, r3))), r4), other(r0, other(r1, other(r2, other(r3, r4))))), all)";print "prove force(none, 0, d5, 0)"
print "read w6 = [0, 1, 0, 0, 1]";print "read d6 = other(compare(r0, row), w6)";print "refute force(none5, 0, d6, 0)"}
