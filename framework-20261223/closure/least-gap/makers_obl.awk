# writes the .obl file for one rank: the same two made things, by three pairs of makers (rank 8: real actors 32 and 64; rank 6: 32 and 16), a twin, done and undone, and the signed words
function and(x,y,  r,b){r=0;b=1; while(x>0&&y>0){if(x%2&&y%2)r+=b; x=int(x/2);y=int(y/2);b*=2} return r}
function xor(x,y,  r,b){r=0;b=1; while(x>0||y>0){if((x%2)!=(y%2))r+=b; x=int(x/2);y=int(y/2);b*=2} return r}
function par(n,  p){p=0; while(n>0){p+=n%2; n=int(n/2)} return p%2}
function B(x,y,  s,i,t){s=0;i=0;t=y; while(t>0){if(t%2)s=xor(s,col[i]); t=int(t/2); i++} return par(and(s,x))}
function list(pre,n,  i,s){for(i=0;i<n;i++)s=s (i?", ":"") pre i; return s}
function j(t){k++; print "prove force(none, 0, " t ", 0)"}
function same(x,y){d++; print "read d" d " = other(compare(" x ", res), compare(" y ", res))"; print "read z" d " = [" zeros "]"; print "prove force(z" d ", 0, d" d ", 0)"}
function bits(x,  i,s,c){n=split(x,c,""); for(i=1;i<=n;i++)s=s (i>1?", ":"") c[i]; return s}
function cross4(p,q,r,s,m){c4++; print "x" c4 "1 = compare([" p "], [" r "])"; print "x" c4 "2 = compare([" p "], [" s "])"; print "x" c4 "3 = compare([" q "], [" r "])"; print "x" c4 "4 = compare([" q "], [" s "])"; print "read y" c4 " = [x" c4 "1, x" c4 "2, x" c4 "3, x" c4 "4]"; print "read c" c4 " = other(y" c4 ", [" bits(m) "])"; print "prove force(four, 0, c" c4 ", 0)"}
function words(name,wp,wq,wr,ws,m,  P,i,n1){split(wp" "wq" "wr" "ws,P," ");
 print "# the same four as signed words: " name; for(i=1;i<=4;i++)print name "w" i " = word(\"" P[i] "\")"
 n1=0; for(i=1;i<=2;i++)for(jj=3;jj<=4;jj++){n1++; print name "s" n1 " = other(enact(enact(" name "w" i ", " name "w" jj "), \"sign\"), enact(enact(" name "w" jj ", " name "w" i "), \"sign\"))"}
 print "read " name "signs = [" name "s1, " name "s2, " name "s3, " name "s4]"; print "read " name "want = other(" name "signs, [" bits(m) "])"; print "prove force(four, 0, " name "want, 0)"}
BEGIN{split(R==8?"22 41 73 134 97 146 148 104":"36 20 11 4 2 1",c," "); for(i=1;i<=R;i++)col[i-1]=c[i]
if(R==8){a=32;b=64; np=split("3 35 4 68 5 69 6 70 7",pv," "); x=7} else {a=32;b=16; np=split("1 33 6 22 2 18 3 19 7",pv," "); x=7}
split("p q r1 s1 r0 s0 rm sm t",pn," "); m=0; for(i=1;i<=np;i++){nm[m]=pn[i]; v[m++]=pv[i]} nm[m]="twin"; v[m++]=pv[3]; for(i=0;i<R;i++){nm[m]="e" i; v[m++]=2^i}
for(i=0;i<R;i++){if(2^i==a)A="e" i; if(2^i==b)BB="e" i}
res=list("e",R); zeros="0"; for(i=1;i<R;i++)zeros=zeros ", 0"
print "# G" R ". Rank " R ", the real comparison form (columns " (R==8?"22,41,73,134,97,146,148,104":"36,20,11,4,2,1") "). " A " is the real actor " a ", " BB " is the real actor " b "; they are silent to each other. t is the first target, 7."
print "# The two actors are made in three ways. The first maker pair is always p, q. The second is r1, s1 (all four other to p, q), r0, s0 (all silent), or rm, sm (two and two)."
print "# Everything that can be read of the made things, and of what they do, is the same each time. Only the four comparisons across the makers differ, and with them the sign between the two orders."
print "model Makers {"; s="  port ["; for(i=0;i<m;i++)s=s (i?", ":"") nm[i]; print s "]"
s="  compare = ["; for(i=0;i<m;i++){s=s (i?", ":"") "["; for(l=0;l<m;l++)s=s (l?",":"") B(v[i],v[l]); s=s "]"} print s "]"; print "}"
print "read four = [0, 0, 0, 0]"; print "case res = [" res "]"
print "# 1. made things: produce(p, q) is the actor " a "; the three second pairs all make the actor " b
same("produce(p, q)",A); same("produce(r1, s1)",BB); same("produce(r0, s0)",BB); same("produce(rm, sm)",BB)
print "# 2. across the makers: all other, all silent, mixed"
cross4("p","q","r1","s1","1111"); cross4("p","q","r0","s0","0000"); cross4("p","q","rm","sm","0011")
print "# 3. the two orders of the two acts on the target t leave the same, whoever made the actors"
same("turn(" A ", turn(" BB ", t))","turn(" BB ", turn(" A ", t))"); same("turn(produce(p, q), turn(produce(r1, s1), t))","turn(produce(r0, s0), turn(produce(p, q), t))")
print "# 4. a twin in place of the maker r1: nothing made or turned shows it"
same("produce(twin, s1)","produce(r1, s1)"); same("turn(produce(twin, s1), turn(produce(p, q), t))","turn(produce(r1, s1), turn(produce(p, q), t))")
print "# 5. done and taken back reads as never done; done once does not"
same("turn(" A ", turn(" A ", t))","t")
print "read once = other(compare(turn(" A ", t), res), compare(t, res))"; print "refute force(z1, 0, once, 0)"
print "# 6. the sign: the four products in both orders. -1 throughout, +1 throughout, no one sign"
words("one","XI","YI","ZX","ZY","1111"); words("nil","XI","ZI","IX","IZ","0000"); words("mix","ZI","XI","ZX","ZZ","0011")
}
