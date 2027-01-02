# makes G7.obl : awk -f ways_obl.awk > G7.obl
function on(a,b){M[I[a],I[b]]=1;M[I[b],I[a]]=1}
BEGIN{n=split("p q r x y z s",N," ");for(i=1;i<=n;i++)I[N[i]]=i
on("p","x");on("q","y");on("r","z")
print "# G7. All ways. p, q, r: three pieces of news, each read by a probe of its own. x, y, z: what makes each piece go the one way. s is silent to all. A way = any of x, y, z together, or none: eight ways, and all are there."
print "# 1 and 2: to know one piece tells nothing of another, neither that it went the one way nor that it did not. 3 and 4: also when something is told of the two together: told that they differ, neither of them is known. 5: but then what one did fixes what the other did. 6: and a third piece is not touched by what is told of the two."
print "model Ways {";s="  port [";for(i=1;i<=n;i++)s=s (i>1?", ":"") N[i];print s "]";print "  compare = [";for(i=1;i<=n;i++){s="    [";for(j=1;j<=n;j++)s=s (j>1?",":"") (M[i,j]+0);print s "]" (i<n?",":"")};print "  ]";print "}"
print "case ways = [s, x, y, other(x, y), z, other(x, z), other(y, z), other(x, other(y, z))]"
print "read a = compare(p, ways)";print "read b = compare(q, ways)";print "read c = compare(r, ways)";print "read told = other(a, b)"
print "refute force(a, 0, b, 0)";print "refute force(a, 0, b, 1)";print "refute force(told, 1, a, 0)";print "refute force(told, 1, a, 1)"
print "read both = change(told, a)";print "prove force(both, 1, b, 0)";print "refute force(told, 1, c, 0)"}
