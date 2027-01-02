import itertools
from fractions import Fraction as Fr
# ---------- the GF(2) world: vectors of 2m bits, pairs (2i, 2i+1)
def B(u,v,m): return sum(((u>>2*i)&1)&((v>>2*i+1)&1) ^ ((u>>2*i+1)&1)&((v>>2*i)&1) for i in range(m))&1
def world(start,m):
    K=list(dict.fromkeys(start)); s=set(K); i=0
    while i<len(K):
        for j in range(i):
            w=K[i]^K[j]
            if B(K[i],K[j],m) and w not in s: s.add(w); K.append(w)
        i+=1
    return K
def indep(vs):
    rows=[]
    for v in vs:
        for r in rows: v=min(v,v^r)
        if v==0: return False
        rows.append(v)
    return True
def max_chart(W,m):
    best=1
    for k in range(2,2*m+1):
        if any(indep(c) and all(B(a,b,m) for a,b in itertools.combinations(c,2)) for c in itertools.combinations(W,k)): best=k
        else: break
    return best
for m in (1,2,3):
    a=[1<<2*i for i in range(m)]; b=[1<<2*i+1 for i in range(m)]; P=[v for i in range(m) for v in (a[i],b[i])]
    alone=world(P,m); linked=world(P+[a[i]^a[i+1] for i in range(m-1)],m)
    print(f"m={m}: largest chart of independent things, pairwise other: pairs alone {max_chart(alone,m)}, linked {max_chart(linked,m) if m<3 else 'see below'}")
# ---------- T2: same made things, all three cross classes (m = 2, linked world = all 15)
m=2; W=world([1,2,4,8,1|4],m)
def M(x,y,z,w): return (B(x,z,m),B(x,w,m),B(y,z,m),B(y,w,m))
cls=lambda t: "zero" if t==(0,0,0,0) else "one" if t==(1,1,1,1) else "mixed"
found={}
for e in W:
    for f in W:
        if e==f or B(e,f,m): continue
        for x in W:
            y=x^e
            if y not in W or not B(x,y,m): continue
            for z in W:
                w=z^f
                if w not in W or not B(z,w,m) or not indep([x,y,z,w]): continue
                found.setdefault((e,f),{}).setdefault(cls(M(x,y,z,w)),(x,y,z,w))
full=[k for k,v in found.items() if len(v)==3]
print("made things e, f silent: pairs (e,f) with all three classes among their independent parent choices:",len(full),"of",len(found))
e,f=full[0]; print("  example e, f =",e,f,found[(e,f)])
other=0; oth_mixed=True
for e in W:
    for f in W:
        if e!=f and B(e,f,m):
            for x in W:
                y=x^e
                if y in W and B(x,y,m):
                    for z in W:
                        w=z^f
                        if w in W and B(z,w,m): other+=1; oth_mixed&=cls(M(x,y,z,w))=="mixed"
print("made things other: parent choices",other,"; all mixed:",oth_mixed)
# ---------- literal check: charge algebra on 4 independent involutions with commutation bits C (twisted group algebra)
def mul(A,Bv,C):  # elements: dict mask -> Fraction coefficient (the 1/sqrt2 factors kept outside)
    out={}
    for s,ca in A.items():
        for t,cb in Bv.items():
            sg=0
            for i in range(4):
                if t>>i&1:
                    for j in range(i+1,4):   # moving g_i (from t) left past g_j in s with j > i
                        if s>>j&1: sg^=C[i][j]
            k=s^t; out[k]=out.get(k,0)+(-1 if sg else 1)*ca*cb
    return {k:v for k,v in out.items() if v}
ok=True; seenl={}
for pat in itertools.product((0,1),repeat=4):
    C=[[0]*4 for _ in range(4)]; C[0][1]=C[1][0]=1; C[2][3]=C[3][2]=1
    for (i,j),bit in zip(((0,2),(0,3),(1,2),(1,3)),pat): C[i][j]=C[j][i]=bit
    for a,bb,c,d in itertools.product((1,-1),repeat=4):
        U={1:a,2:bb}; V={4:c,8:d}
        UV=mul(U,V,C); VU=mul(V,U,C)
        lam=[l for l in (1,-1) if UV=={k:l*v for k,v in VU.items()}]
        const=len(set(pat))==1
        ok&=(len(lam)>0)==const and (not const or lam[0]==(1 if pat[0]==0 else -1))
print("cross-matrix criterion rechecked (16 patterns x 16 sign choices):",ok)
