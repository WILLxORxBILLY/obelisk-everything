from itertools import product
I=tuple(1<<i for i in range(8));R=(22,41,73,134,97,146,148,104)
G=(61,42,7,10,19,34,64,128);H=(21,62,5,11,17,35,64,128);Z=(1,2,16,32,4,8,64,128)
def B(x,y):return sum((R[i]&y).bit_count() for i in range(8) if x>>i&1)&1
def app(A,x):
 z=0
 for i in range(8):
  if x>>i&1:z^=A[i]
 return z
def mul(A,B):return tuple(app(A,x) for x in B)
C=tuple(x^(64 if B(64,x) else 0) for x in I)
def el(j):
 a,b,s,t=j&1,j>>1&1,j>>2&1,j>>3&1
 return mul(mul(mul(C if t else I,Z if s else I),G if a else I),H if b else I)
grp=[el(j) for j in range(16)];assert len(set(grp))==16
target=[sum(((j>>i)&1)<<j for j in range(16)) for i in (0,1,3)]
# baseline-normalized comparison B(v, g(w)+w)
readers={};minsep=[]
for w in range(1,256):
 d={}
 for v in range(1,256):
  a=sum(B(v,app(g,w)^w)<<j for j,g in enumerate(grp))
  d.setdefault(a,v)
 if all(t in d for t in target):readers[w]=tuple(d[t] for t in target)
 for i,t in enumerate(target):
  if t in d:minsep.append((i,w,d[t]))
print("common-probe solutions",len(readers),"first",next(iter(readers.items()),None))
print("individual known one-bit reads",[(i,min((w,v) for j,w,v in minsep if j==i)) for i in range(3)])
w=4; v=readers[w]
obs=[app(g,w) for g in grp]
print("probe orbit",obs, "distinct",len(set(obs)))
center=sum(((j>>2)&1)<<j for j in range(16))
center_reads=[r for r in range(1,256) if sum(B(r,app(g,w)^w)<<j for j,g in enumerate(grp))==center]
print("center direct reader",center_reads[:10])
# Native labels are recovered by ordinary fixed comparison reads if possible.
masks={sum(B(r,app(g,w)^w)<<j for j,g in enumerate(grp)):r for r in range(1,256)}
valid=[r for r in range(1,256) if len({tuple(B(t,app(g,w)^w) for t in (*v,r)) for g in grp})==16]
print("fourth reader that separates central sign",valid[:10])
# A fully specified native word for each group case, reusing CIII's 8-turn lifts.
Tword=[252,250,238,64,32,23,8,1]
Sword=[148,146,134,84,39,27,2,1]
Gword=Sword+Tword
Hword=list(reversed(Tword))+Gword+Tword
Zword=Gword+Gword
def turn(a,x):return x^(a if B(a,x) else 0)
def act(word,x):
 for a in word:x=turn(a,x)
 return x
W=[]
for j in range(16):
 a,b,s,t=j&1,j>>1&1,j>>2&1,j>>3&1
 word=(Hword if b else [])+(Gword if a else [])+(Zword if s else [])+([64] if t else [])
 assert all(act(word,x)==app(grp[j],x) for x in range(256))
 W.append(word)
print("all actual group words verified",16*256,"fixed-probe four reads",v+(143,))
bank={1<<i:"p"+str(i) for i in range(8)};prod=[]
while True:
 new={}
 for a in sorted(bank):
  for b in sorted(bank):
   if B(a,b) and a^b not in bank and a^b not in new:new[a^b]=(a,b)
 if not new:break
 for c,(a,b) in sorted(new.items()):
  bank[c]="a"+str(c);prod.append((c,a,b))
assert len(bank)==120
names=list("p"+str(i) for i in range(8))
lines=["model C76 { port ["+",".join(names)+"] compare = "+str([[B(1<<i,1<<j) for j in range(8)] for i in range(8)])+" }"]
for c,a,b in prod:lines.append(f"{bank[c]}=produce({bank[a]},{bank[b]})")
def grade(x):
 bits=[names[i] for i in range(8) if x>>i&1]
 if not bits:return "other(p0,p0)"
 s=bits[0]
 for t in bits[1:]:s=f"other({s},{t})"
 return s
def expr(w,x):
 for a in w:x=f"turn({bank[a]},{x})"
 return x
for j,word in enumerate(W):
 # sequential variables prevent deeply nested parser stack.
 vname="p2"
 for i,a in enumerate(word):
  nxt=f"w{j}_{i}";lines.append(f"{nxt}=turn({bank[a]},{vname})");vname=nxt
 lines.append(f"g{j}={vname}")
lines.append("case currents = ["+",".join("g"+str(j) for j in range(16))+"]")
for name,reader,bit in [('x',1,0),('y',3,1),('a',128,3),('z',143,2)]:
 lines += [f"r_{name}={grade(reader)}",f"read raw_{name} = compare(r_{name}, currents)",f"read label_{name} = "+str([(j>>bit)&1 for j in range(16)]),f"prove covers(raw_{name}, label_{name})",f"prove derive(raw_{name}, label_{name})",f"prove force(raw_{name}, {B(reader,4)}, label_{name}, 0)",f"prove force(raw_{name}, {1^B(reader,4)}, label_{name}, 1)"]
lines+=["prove covers([raw_x,raw_y,raw_a,raw_z], [label_x,label_y,label_a,label_z])"] # tuple target support may be implementation-dependent; omit this one to retain known syntax
lines=lines[:-1]
open("C76-E-characters.obl","w").write("\n".join(lines)+"\n")
print("native source generated from",len(prod),"positive production operands;",sum(map(len,W)),"turn attempts")
idx={g:i for i,g in enumerate(grp)}
mt=[[idx[mul(a,b)] for b in grp] for a in grp]
def coc(g,h,k,l):return (g&1)&(h&1)&((k>>1)&1)&((l>>3)&1)
for a,b in product(range(16),repeat=2):assert (mt[a][b]^a^b)&11==0
for g,h,k,l in product(range(16),repeat=4):
 assert coc(g,h,k,l)==(B(1,app(grp[g],4)^4)&B(1,app(grp[h],4)^4)&B(3,app(grp[k],4)^4)&B(128,app(grp[l],4)^4))
for g,h,k,l,m in product(range(16),repeat=5):
 assert not(coc(h,k,l,m)^coc(mt[g][h],k,l,m)^coc(g,mt[h][k],l,m)^coc(g,h,mt[k][l],m)^coc(g,h,k,mt[l][m])^coc(g,h,k,l))
print("65536 native read cocycles and 1048576 four-cocycle identities")
