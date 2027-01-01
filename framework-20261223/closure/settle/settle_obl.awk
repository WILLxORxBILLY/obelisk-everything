# makes G4.obl : awk -f settle_obl.awk > G4.obl
function on(a,b){M[I[a],I[b]]=1;M[I[b],I[a]]=1}
BEGIN{n=split("s t a b c m q",N," ");for(i=1;i<=n;i++)I[N[i]]=i
on("s","t");on("s","a");on("s","b");on("t","a");on("t","b");on("a","b");on("q","c");on("q","m")
print "# G4. The act that cuts a link does not know of its bend. s and t stand at the two ends, a and b are the two new things, all next to each other (G3). c: what is changed round the link, so that it has a bend. It is silent to both ends and to both new things. q: a new place, that reads the miss of the law. m: a patch that takes that miss away."
print "# 1 and 2: the cut comes out the same, with c and without it. 3: q reads c, so the law fails there. 4: after the cut alone it still fails. 5: with the patch it holds. 6: but where there is no bend, the same patch makes a miss. So whoever lays the patch must know of c, and the cut does not."
print "model Settle {";s="  port [";for(i=1;i<=n;i++)s=s (i>1?", ":"") N[i];print s "]";print "  compare = [";for(i=1;i<=n;i++){s="    [";for(j=1;j<=n;j++)s=s (j>1?",":"") (M[i,j]+0);print s "]" (i<n?",":"")};print "  ]";print "}"
print "case all = [s, t, a, b, c, m, q]";print "case here = [q, c]";print "read none = [0, 0, 0, 0, 0, 0, 0]";print "read none2 = [0, 0]"
print "read d1 = other(compare(turn(a, turn(c, s)), all), compare(turn(a, s), all))";print "prove force(none, 0, d1, 0)"
print "read d2 = other(compare(turn(b, turn(c, t)), all), compare(turn(b, t), all))";print "prove force(none, 0, d2, 0)"
print "read d3 = compare(c, here)";print "refute force(none2, 0, d3, 0)"
print "read d4 = compare(other(c, other(turn(a, s), turn(b, t))), here)";print "refute force(none2, 0, d4, 0)"
print "read d5 = compare(other(c, m), here)";print "prove force(none2, 0, d5, 0)"
print "read d6 = compare(m, here)";print "refute force(none2, 0, d6, 0)"}
