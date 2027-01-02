# makes G3.obl : awk -f links_obl.awk > G3.obl
function on(a,b){M[I[a],I[b]]=1;M[I[b],I[a]]=1}
function model(name,list,  i,j,s){n=split(list,N," ");print "model " name " {";s="  port [";for(i=1;i<=n;i++)s=s (i>1?", ":"") N[i];print s "]";print "  compare = [";for(i=1;i<=n;i++){s="    [";for(j=1;j<=n;j++)s=s (j>1?",":"") (M[i,j]+0);print s "]" (i<n?",":"")};print "  ]";print "}"}
BEGIN{n=split("s t a b u v w",N," ");for(i=1;i<=n;i++)I[N[i]]=i
on("s","t");on("s","a");on("s","b");on("t","a");on("t","b");on("a","b");on("u","v");on("v","w");on("u","w")
print "# G3. A link is cut in three by one turn at each end. s and t stand at its two ends. a and b are its two new things. All four are next to each other."
print "# 1 to 4: turned each by its own new thing, the two ends are no more next to each other, and what was one link is three: s + a, a, b, t + b. 5: with one new thing only, and both ends turned by it, the link stays. 6: what stood at the end before is still next to the other end, and it is next to what stands there now."
print "# 7 and 8: the countermodel. u, v and w are all next to all. Put lengths on u - v and v - w only. Both are comparing links, and yet u and w make one thing in one act, two links of lengths apart."
model("Cut","s t a b u v w")
print "case row = [turn(a, s), a, b, turn(b, t)]";print "case halves = [turn(a, s), a, turn(a, t)]";print "case was = [t, turn(a, s)]";print "case lengths = [u, v, w]"
j("prove","turn(a, s)","row","0, 1, 0, 0");j("prove","a","row","1, 0, 1, 0");j("prove","b","row","0, 1, 0, 1");j("prove","turn(b, t)","row","0, 0, 1, 0")
j("refute","turn(a, s)","halves","0, 1, 0");j("prove","s","was","1, 1");j("refute","u","lengths","0, 1, 0");j("prove","produce(u, w)","lengths","1, 0, 1")}
# the reading of x by the list is w, at every place: the two together are nothing
function j(how,x,list,w,  z){k++;z=w;gsub(/1/,"0",z);print "read w" k " = [" w "]";print "read z" k " = [" z "]";print "read d" k " = other(compare(" x ", " list "), w" k ")";print how " force(z" k ", 0, d" k ", 0)"}
