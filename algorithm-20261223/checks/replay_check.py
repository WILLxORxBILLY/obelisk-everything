"""Own replays of counts the Drive syntheses report. Agent-written 2026-12-23.
Reimplements from the stated rules; runs no file from the collection. python3 -I replay_check.py"""
import itertools, collections
OK=[]
def check(name,c): OK.append(c); print(f"{len(OK):2d} {'PASS' if c else 'FAIL'} {name}")

# 1. All-length memory theorem (EXECUTION-SETTLEMENT §III): guarded adjacent crossing on n ordered slots.
def classes(n):
    pairs=[(i,j) for i in range(n) for j in range(i+1,n)]
    def B(t,i,j): return 0 if i==j else t[pairs.index((min(i,j),max(i,j)))]
    def step(t,i):
        b=B(t,i,i+1)
        if not b: return b,t
        # slot i gets x+y, slot i+1 gets x (x old slot i, y old slot i+1)
        new={}
        for (a,c) in pairs:
            def comb(s):  # profile of new slot s as set of old slots
                return {i,i+1} if s==i else ({i} if s==i+1 else {s})
            v=0
            for p in comb(a):
                for q in comb(c): v^=B(t,p,q)
            new[(a,c)]=v
        return b,tuple(new[p] for p in pairs)
    states=list(itertools.product([0,1],repeat=len(pairs)))
    acts=range(n-1)
    tr={s:[step(s,i) for i in acts] for s in states}
    cls={s:0 for s in states}
    while True:
        sig={s:tuple((o,cls[t]) for o,t in tr[s]) for s in states}
        ids={}; new={s:ids.setdefault(sig[s],len(ids)) for s in states}
        if len(ids)==len(set(cls.values())): return len(ids)
        cls=new
got=[classes(n) for n in range(1,7)]
check(f"guarded adjacent crossing, future classes n=1..6 = {got} (source: 1,2,7,50,788,26282)", got==[1,2,7,50,788,26282])

# 1b. The block formula of the same theorem: 2^(n(n-1)/2) = sum over compositions a of n of prod f[a_i] * 2^D(a),
# D = sum_{j>i+1} a_i a_j; then N(n) = sum over compositions of prod f[a_i].
def comps(n):
    if n==0: yield (); return
    for k in range(1,n+1):
        for c in comps(n-k): yield (k,)+c
f={}
for m in range(1,11):
    tot=2**(m*(m-1)//2); rest=0
    for a in comps(m):
        if a==(m,): continue
        D=sum(a[i]*a[j] for i in range(len(a)) for j in range(i+2,len(a)))
        pr=1
        for x in a: pr*=f[x]
        rest+=pr*2**D
    f[m]=tot-rest
N=[]
for n in range(1,11):
    t=0
    for a in comps(n):
        pr=1
        for x in a: pr*=f[x]
        t+=pr
    N.append(t)
check(f"block formula N(n), n=1..10 = {N}; matches brute force for n<=6, and the recurrence values 1771437, 237243586, 62930459236, 33085864561012 for n=7..10", N[:6]==got and N[6:]==[1771437,237243586,62930459236,33085864561012])
check(f"fixed-width memory for n=6: ceil(log2 {got[5]}) = {(got[5]-1).bit_length()} bits (source: 15)", (got[5]-1).bit_length()==15)

# 2. Task 85 (3-studies/observatory-NOT-AUTHORITATIVE/GrandFinal/Inquiry.md): answer 2, leave both ready 3, restore 6.
from collections import deque
n5=5; P5=[(i,j) for i in range(n5) for j in range(i+1,n5)]   # lexicographic, least significant bit first
def bits(w): return tuple((w>>k)&1 for k in range(len(P5)))
def B5(t,i,j): return 0 if i==j else t[P5.index((min(i,j),max(i,j)))]
def req(t,j):
    b=B5(t,j,j+1)
    if not b: return 0,t
    comb=lambda s:{j,j+1} if s==j else ({j} if s==j+1 else {s})
    return 1,tuple(sum(B5(t,p,q) for p in comb(a) for q in comb(c))%2 for (a,c) in P5)
W=[726,1018,760,924,946,1016,916,734]; T0=tuple(bits(w) for w in W)
q=[B5(t,0,3) for t in T0]
def run(tup,j): return [req(t,j) for t in tup]
def shortest(tup,orig,goal,cap=12):  # common-reply path from a branch tuple to its goal
    seen={tup}; dq=deque([(tup,0)])
    while dq:
        u,d=dq.popleft()
        if goal(u,orig): return d
        if d==cap: continue
        for j in range(n5-1):
            r=run(u,j)
            if len({b for b,_ in r})!=1: continue
            v=tuple(x for _,x in r)
            if v not in seen: seen.add(v); dq.append((v,d+1))
    return None
goals={'answer':lambda u,o:True,
       'both ready':lambda u,o:all(B5(t,1,2) and B5(t,2,3) for t in u),
       'restore':lambda u,o:u==o}
res={}
for name,g in goals.items():
    best=None; seen={T0}; dq=deque([(T0,0)])
    while dq:
        u,d=dq.popleft()
        if best is not None and d>=best: continue
        for j in range(n5-1):
            r=run(u,j); rep=[b for b,_ in r]; v=tuple(x for _,x in r)
            if len(set(rep))==1:
                if v not in seen: seen.add(v); dq.append((v,d+1))
            elif all(rep[i]==q[i] for i in range(8)) or all(rep[i]!=q[i] for i in range(8)):
                ds=[]
                for side in (0,1):
                    idx=[i for i in range(8) if q[i]==side]
                    ds.append(shortest(tuple(v[i] for i in idx),tuple(T0[i] for i in idx),g))
                if None not in ds:
                    tot=d+1+max(ds); best=tot if best is None else min(best,tot)
    res[name]=best
check(f"Task 85 worst-case depths from scratch: {res} (source: 2, 3, 6)", res=={'answer':2,'both ready':3,'restore':6})

enc=lambda t:sum(b<<k for k,b in enumerate(t))
t=bits(726); a=req(req(t,1)[1],2)[1]; b=req(req(t,2)[1],1)[1]
check(f"world 726: orders 12 and 21 leave tables {enc(a)} and {enc(b)}; request 0 replies {req(a,0)[0]} and {req(b,0)[0]} (source: 885 and 404, request 0 distinguishes them)", (enc(a),enc(b))==(885,404) and req(a,0)[0]!=req(b,0)[0])

# 3. The crossing law as the one active survivor (GAMMA §1; 3-studies/otherness/gamma-logic-01a2913b/Report.md §3).
# Questions are rows on a two-point orbit; s swaps the two entries; terms are XOR-combinations of x, s(x), y, s(y): 16 term functions.
rows=list(itertools.product([0,1],repeat=2)); sw=lambda r:(r[1],r[0]); xr=lambda a,b:(a[0]^b[0],a[1]^b[1])
def term(c):
    def F(x,y):
        out=(0,0)
        for bit,v in zip(c,(x,sw(x),y,sw(y))):
            if bit: out=xr(out,v)
        return out
    return F
survivors=[]
for c in itertools.product([0,1],repeat=4):
    F=term(c)
    keeps=all(F(x,x)==x for x in rows)                                # a repeated question remains itself
    rev=all(len({F(x,y) for y in rows})==4 for x in rows)             # reversible in y at each x
    if keeps and rev: survivors.append((c, any(F(x,y)!=y for x in rows for y in rows)))
names={(0,0,1,0):'F=y (passive exchange)',(1,1,0,1):'F=x xor s(x xor y)'}
check(f"16 term functions; survivors {[names.get(c,c) for c,_ in survivors]}; active ones {[names.get(c,c) for c,a in survivors if a]} (source: exactly two, only x xor s(x xor y) active)",
      len(survivors)==2 and [c for c,a in survivors if a]==[(1,1,0,1)])

# 4. Compression defect (THE-OPERATIONAL-SPINE §II): with T*=T, T^2=I and P an orthogonal projection,
#    on ran P: D = I-(PTP)^2 = PT(I-P)TP = L*L with L=(I-P)TP; and if PTP=0 then (JT)^2=-I on ran P + T ran P, J=2P-I.
import numpy as np
rng=np.random.default_rng(20261223); ok1=ok2=True
for _ in range(300):
    n=int(rng.integers(2,8)); Q,_=np.linalg.qr(rng.normal(size=(n,n)))
    T=Q@np.diag(rng.choice([-1.0,1.0],n))@Q.T
    k=int(rng.integers(1,n)); U,_=np.linalg.qr(rng.normal(size=(n,k))); P=U@U.T
    L=(np.eye(n)-P)@T@P
    ok1&=np.allclose(P-(P@T@P)@(P@T@P), P@T@(np.eye(n)-P)@T@P) and np.allclose(P@T@(np.eye(n)-P)@T@P, L.T@L)
for _ in range(100):   # PTP=0: T swaps a subspace V with an orthogonal subspace W
    k=int(rng.integers(1,4)); n=2*k+int(rng.integers(0,3)); Q,_=np.linalg.qr(rng.normal(size=(n,n)))
    V,W=Q[:,:k],Q[:,k:2*k]; R=Q[:,2*k:]
    T=V@W.T+W@V.T+R@np.diag(rng.choice([-1.0,1.0],n-2*k))@R.T; P=V@V.T
    C=Q[:,:2*k]; J=2*P-np.eye(n)
    ok2&=np.allclose(P@T@P,0) and np.allclose(C.T@(J@T@J@T)@C,-np.eye(2*k))
check("compression defect: D = I-(PTP)^2 = PT(I-P)TP = L*L on ran P (300 random cases)", ok1)
check("when PTP=0, (JT)^2 = -I on ran P + T ran P with J=2P-I (100 random cases)", ok2)

# 5. The cone of pooled counts (3-studies/otherness/axiom-return-1220/Result.md): net count over all ordered pairs of a batch
#    with a+ matches and a- mismatches is (a+ - a-)^2; pooled A,B,D give t^2-x^2-z^2 = 4(AD-B^2) = 4*sum_{i<j}(a_i b_j - a_j b_i)^2.
import random as _r; _r.seed(7); ok=True
for _ in range(2000):
    batches=[(_r.randint(0,4),_r.randint(0,4),_r.randint(0,4),_r.randint(0,4)) for _ in range(_r.randint(1,4))]
    a=[ap-am for ap,am,bp,bm in batches]; b=[bp-bm for ap,am,bp,bm in batches]
    for ap,am,bp,bm in batches:
        rep=[1]*ap+[-1]*am; ok&=sum(u*v for u in rep for v in rep)==(ap-am)**2
    A=sum(x*x for x in a); Bc=sum(x*y for x,y in zip(a,b)); D=sum(y*y for y in b)
    t,x,z=A+D,2*Bc,A-D
    ok&= t*t-x*x-z*z==4*(A*D-Bc*Bc)==4*sum((a[i]*b[j]-a[j]*b[i])**2 for i in range(len(a)) for j in range(i+1,len(a)))
check("pooled counts: self-pair net count (a+ - a-)^2, and t^2-x^2-z^2 = 4(AD-B^2) = 4 sum (a_i b_j - a_j b_i)^2 (2,000 cases)", ok)

# 6. Order ideals (HOW-THE-BREAKTHROUGHS §6, M16): {A xor B : A,B ideals} = convex subsets; all subsets convex iff height <= 2.
def posets(m):
    E=[(i,j) for i in range(m) for j in range(m) if i!=j]
    for bitsE in itertools.product([0,1],repeat=len(E)):
        R={e for e,bb in zip(E,bitsE) if bb}
        if any((j,i) in R for (i,j) in R): continue
        if any((i,k) not in R for (i,j) in R for (j2,k) in R if j==j2 and i!=k): continue
        yield R
cnt=[];ok_conv=ok_h=True
for m in range(0,5):
    c=0
    for R in posets(m):
        c+=1; le=lambda i,j:i==j or (i,j) in R
        subs=[frozenset(x for x in range(m) if (S>>x)&1) for S in range(2**m)]
        ideals=[S for S in subs if all(i in S for j in S for i in range(m) if le(i,j))]
        diffs={A^B for A in ideals for B in ideals}
        conv={S for S in subs if all(y in S for x in S for z in S for y in range(m) if le(x,y) and le(y,z))}
        ok_conv&= diffs==conv
        height3=any((i,j) in R and (j,k) in R for i in range(m) for j in range(m) for k in range(m))
        ok_h&= (len(diffs)==2**m) == (not height3)
    cnt.append(c)
check(f"labelled posets on 0..4 points {cnt} (source: 1,1,3,19,219); ideal differences = convex sets; all 2^m patterns iff no 3-chain", cnt==[1,1,3,19,219] and ok_conv and ok_h)

# 7. Outside witness and isolated triangle (3-studies/otherness/invariant-crosscheck/README.md; PUBLIC-RECORD §4).
okA=okB=True; closed=[]; tri=[]; total=0
for n in range(1,7):
    E=[(i,j) for i in range(n) for j in range(i+1,n)]; cc=ct=0
    for m in range(2**len(E)):
        total+=1
        B=[[0]*n for _ in range(n)]
        for k,(i,j) in enumerate(E):
            if m>>k&1: B[i][j]=B[j][i]=1
        row=[tuple(r) for r in B]
        K=[[int(row[x]!=row[y] and B[x][y]==0) for y in range(n)] for x in range(n)]
        krow=[tuple(r) for r in K]
        dec=all(row[x]==row[y] for x in range(n) for y in range(n) if krow[x]==krow[y])
        KK=[[int(krow[x]!=krow[y] and K[x][y]==0) for y in range(n)] for x in range(n)]
        wit=all(any(row[z]!=row[x] and row[z]!=row[y] and B[z][x]!=B[z][y] for z in range(n))
                for x in range(n) for y in range(n) if B[x][y])
        okA&= dec==(KK==B)==wit
        if all(any(row[z]==tuple(a^b for a,b in zip(row[x],row[y])) for z in range(n)) for x in range(n) for y in range(n) if B[x][y]):
            cc+=1
            profs=set(row)
            def sees(p,q): return p[row.index(q)] if q in row else 0
            iso=any(all(sees(a,b) for a in T for b in T if a!=b) and all(not sees(o,a) for o in profs-set(T) for a in T)
                    for T in itertools.combinations(profs,3))
            okB&= (not dec)==iso
            ct+=iso
    closed.append(cc); tri.append(ct)
check(f"all {total} graphs to six positions: K-row decoder exists iff K(K(B))=B iff every positive pair has an outside witness", okA and total==33867)
check(f"positive-closed graphs n=1..6 {closed}, with isolated triangle {tri} (source: 1,1,2,11,66,361 and 0,0,1,10,65,360); decoder fails iff isolated triangle", okB and closed==[1,1,2,11,66,361] and tri==[0,0,1,10,65,360])

# 8. One continuing actuator (3-studies/otherness/gamma-necessity-01a2913b/Report.md; GAMMA §4):
#    legal(i,s) iff s_i=1 and |s & L_i|=1; next = s xor M_i; keep the greatest set of states with an infinite path;
#    pairs survive while some send continues both into a surviving pair; source: 97 states, 119 edges, 79/14/4,
#    pair counts 9409,2815,981,777,765,761,761 and 29 classes, on both wirings.
WIR={0:([76,84,59,181,110,156,147,104],[0,0,35,161,98,128,131,0]),
     1:([206,213,35,161,98,156,147,107],[76,84,0,0,0,28,16,104])}
res8=[]
for w,(M,L) in WIR.items():
    legal=lambda i,st:(st>>i)&1 and bin(st&L[i]).count('1')==1
    V=set(range(256))
    while True:
        V2={st for st in V if any(legal(i,st) and (st^M[i]) in V for i in range(8))}
        if V2==V: break
        V=V2
    acts={st:[i for i in range(8) if legal(i,st) and (st^M[i]) in V] for st in V}
    edges=sum(len(a) for a in acts.values()); outd=sorted(collections.Counter(len(a) for a in acts.values()).items())
    Rel={(x,y) for x in V for y in V}; seq=[len(Rel)]
    while True:
        R2={(x,y) for (x,y) in Rel if any(i in acts[y] and (x^M[i],y^M[i]) in Rel for i in acts[x])}
        seq.append(len(R2))
        if R2==Rel: break
        Rel=R2
    eq=all((y,x) in Rel for (x,y) in Rel) and all((x,z) in Rel for (x,y) in Rel for (y2,z) in Rel if y==y2)
    cls={frozenset(y for y in V if (x,y) in Rel) for x in V}
    res8.append((len(V),edges,outd,seq,eq,len(cls)))
import collections
ok=all(r[0]==97 and r[1]==119 and r[2]==[(1,79),(2,14),(3,4)] and r[3]==[9409,2815,981,777,765,761,761] and r[4] and r[5]==29 for r in res8)
check(f"one continuing actuator, both wirings: {[(r[0],r[1],r[5]) for r in res8]} (states, edges, classes); pair counts {res8[0][3]} (source: 97, 119, 79/14/4, 9409..761, 29 classes)", ok)

# 9. Phase on the same system (gamma-necessity §3): x = M^-1 s, k = |s & Omega|, n = k + sum_acting (3-d_i) x_i mod 4,
#    claimed n(t)=n(s)+1 mod 4 on every legal edge; image sizes along continuing paths 97,72,56,43,35,33,32,32,32.
def solve(M,st):            # x with xor_i x_i M_i = st
    for x in range(256):
        acc=0
        for i in range(8):
            if x>>i&1: acc^=M[i]
        if acc==st: return x
ok9=True; imgs=[]
for w,(M,L) in WIR.items():
    legal=lambda i,st:(st>>i)&1 and bin(st&L[i]).count('1')==1
    Om=0
    for l in L: Om|=l
    acting=[i for i in range(8) if L[i]]
    ok9&= all((M[i]&Om)==L[i] and bin(L[i]).count('1')%2==1 for i in acting)
    X={st:solve(M,st) for st in range(256)}
    def n(st): return (bin(st&Om).count('1')+sum((3-bin(L[i]).count('1'))*((X[st]>>i)&1) for i in acting))%4
    ok9&= all(n(st^M[i])==(n(st)+1)%4 for st in range(256) for i in range(8) if legal(i,st))
    V=set(range(256))
    while True:
        V2={st for st in V if any(legal(i,st) and (st^M[i]) in V for i in range(8))}
        if V2==V: break
        V=V2
    cur=set(V); sizes=[len(cur)]
    for _ in range(8):
        cur={st^M[i] for st in cur for i in range(8) if legal(i,st) and (st^M[i]) in V}; sizes.append(len(cur))
    imgs.append(sizes)
check(f"phase n(t)=n(s)+1 mod 4 on every legal edge of both wirings; image sizes {imgs[0]} (source: 97,72,56,43,35,33,32,32,32)", ok9 and all(x==[97,72,56,43,35,33,32,32,32] for x in imgs))

# 10. Frame-query census (3-studies/exchange-and-witnesses/frame-query-01a290db/Result.md; PROOF-BANK §1).
Zc,Ec,Mc,Fc=(0,0),(1,0),(0,1),(1,1)
Bf=lambda u,v:(u[0]*v[1]+u[1]*v[0])%2
Tt=lambda a,b:((b[0]+Bf(a,b)*a[0])%2,(b[1]+Bf(a,b)*a[1])%2)
NZ=[Ec,Mc,Fc]
trip=[t for t in itertools.product([Zc,Ec,Mc,Fc],repeat=3) if t.count(Zc)==1 and len(set(t)-{Zc})==2]
elig=[t for t in trip if (Bf(t[1],t[0])+Bf(t[1],t[2]))%2==1]
def C(i,t):
    t=list(t); a,x=t[i],t[i+1]; t[i],t[i+1]=Tt(a,x),a; return tuple(t)
chi={t:Bf(Fc,Tt(t[0],Tt(t[1],Tt(t[2],Ec)))) for t in trip}
idx={t:k for k,t in enumerate(trip)}
nxt=[[idx[C(i,t)] for t in trip] for i in (0,1)]
g={c:{t:tuple(Tt(c,u) for u in t) for t in trip} for c in NZ}
depths=collections.Counter(); fixed_never=True; nfixed=0
for m in range(4096):
    grant={elig[k] for k in range(12) if m>>k&1}
    cls=[int(t in grant) for t in trip]; d=0; resolved=None
    while True:
        if all(chi[trip[a]]==chi[trip[b]] for a in range(18) for b in range(18) if cls[a]==cls[b]): resolved=d; break
        sig=[(cls[a],cls[nxt[0][a]],cls[nxt[1][a]]) for a in range(18)]
        ids={}; new=[ids.setdefault(x,len(ids)) for x in sig]
        if len(set(new))==len(set(cls)): break
        cls=new; d+=1
    isfixed=any(all((g[c][t] in grant)==(t in grant) for t in trip) for c in NZ)
    nfixed+=isfixed; fixed_never&= isfixed==(resolved is None)
    depths[resolved if resolved is not None else 'never']+=1
got10=[depths[k] for k in (1,2,3,4,5)]+[depths["never"]]; assert depths[0]==0
check(f"frame-query census: 18 triples, 12 eligible; depths 1..5 {got10[:5]}, never {got10[5]}; never-resolved = fixed by a frame turn ({nfixed}) (source: 50,1264,1542,1038,18 and 184)",
      len(trip)==18 and len(elig)==12 and got10==[50,1264,1542,1038,18,184] and nfixed==184 and fixed_never)

# 11. Selector obstruction (3-studies/otherness/gamma-reduction-01a2913b/Report.md; GAMMA §3).
Mr=[76,84,59,181,110,156,147,104]
Mb=lambda i,j:(Mr[i]>>j)&1
assert all(Mb(i,j)==Mb(j,i) for i in range(8) for j in range(8)) and all(Mb(i,i)==0 for i in range(8))
Bq=lambda u,v:sum(((u>>i)&1)*((v>>j)&1)*Mb(i,j) for i in range(8) for j in range(8))%2
cq=lambda x:sum(((x>>i)&1)*((x>>j)&1)*Mb(i,j) for i in range(8) for j in range(i+1,8))%2
qq=lambda x:cq(x)^(bin(x).count('1')%2)
moves=lambda x:[x^(1<<i) for i in range(8) if Bq(1<<i,x)]
flip_ok=all(cq(y)!=cq(x) and qq(y)==qq(x) for x in range(256) for y in moves(x))
tab={(a,b):sum(1 for x in range(1,256) if qq(x)==a and cq(x)==b) for a in (0,1) for b in (0,1)}
dirs=set(1<<i for i in range(8)); sizes=[len(dirs)]
while True:
    new=dirs|{v^(Bq(a,v)*a) for a in dirs for v in dirs}
    if new==dirs: break
    dirs=new; sizes.append(len(dirs))
# maximum bipartite matching: nonzero inputs -> outputs by one positive primitive move
match={}
def aug(x,seen):
    for y in moves(x):
        if y in seen: continue
        seen.add(y)
        if y not in match or aug(match[y],seen): match[y]=x; return True
    return False
msize=sum(aug(x,set()) for x in range(1,256))
zeros=[x for x in range(1,256) if cq(x)==0]
lines={frozenset((x,y,x^y)) for x in zeros for y in zeros if x!=y and cq(x^y)==0 and Bq(x,y)==0}
perpt=collections.Counter(p for L in lines for p in L)
S=sum((-1)**cq(x) for x in range(256))
check(f"selector obstruction: table q/c {tab}, every positive turn flips c and keeps q, closure sizes {sizes}, max matching {msize} of 255, singular lines {len(lines)} with {set(perpt.values())} per point, S={S} (source: 63/56/72/64, 8->24->78->136, 240, 1,575 and 35, S=16)",
      tab=={(0,0):63,(0,1):56,(1,0):72,(1,1):64} and flip_ok and sizes==[8,24,78,136] and msize==240 and len(lines)==1575 and set(perpt.values())=={35} and S==16)

# 12. Forced four-step cycle (3-studies/otherness/wiring-01a290db/Report.md §3; FIVE-CONTACT §2).
rail={0:(1,0),1:(0,0),2:(0,1),3:(1,1)}; lab={v:k for k,v in rail.items()}
def Bx(a,b): return ((2*a-b)%4,a)
def Bi(u,v): return (v,(2*v-u)%4)
def Rm(a,b): ra,rb=rail[a],rail[b]; return (lab[(ra[0]&rb[0],ra[1]&rb[1])],lab[(ra[0]|rb[0],ra[1]|rb[1])])
st12=[t for t in itertools.product(range(4),repeat=3) if sorted(t,key=lambda z:z%2)[0]%2==0 and sum(1 for z in t if z%2==0)==1
      and len({z for z in t if z%2==1})==1]
def succs(t):
    out=set()
    for (i,j) in ((0,1),(1,2)):                      # the minimum graph: edges 1-2 and 2-3
        for op in (Bx,Bi,Rm):
            u=list(t); u[i],u[j]=op(t[i],t[j]); u=tuple(u)
            if u!=t and u in st12: out.add(u)
    return sorted(out)
opts={t:succs(t) for t in st12}
ntab=1
for t in st12: ntab*=len(opts[t])
def O(y,h): return (1,1,h) if y==1 else (h,3,3)
def Dd(y,h): return (1,h,1) if y==1 else (3,h,3)
eight=[f(y,h) for y in (1,3) for h in (0,2) for f in (O,Dd)]
restr=list(itertools.product(*[opts[t] for t in eight]))
def conds(f):
    pred=all(any(f[s]==O(y,h) for s in eight) for y in (1,3) for h in (0,2))
    noundo=all(f.get(f[O(y,h)])!=O(y,h) for y in (1,3) for h in (0,2))
    return pred,noundo
cnt=collections.Counter()
for r in restr:
    f=dict(zip(eight,r)); pr,nu=conds(f)
    cnt['p']+=pr; cnt['n']+=nu; cnt['b']+=pr and nu
other=1
for t in st12:
    if t not in eight: other*=len(opts[t])
survivor=[dict(zip(eight,r)) for r in restr if all(conds(dict(zip(eight,r))))]
cyc=survivor[0][O(1,0)]==Dd(1,2) and survivor[0][Dd(1,2)]==O(1,2) and survivor[0][O(1,2)]==Dd(1,0) and survivor[0][Dd(1,0)]==O(1,0) if len(survivor)==1 else False
check(f"wiring: 12 states, {ntab} full tables, {len(restr)} rules on the eight O/D states; predecessor {cnt['p']*other}/{cnt['p']}, no-undo {cnt['n']*other}/{cnt['n']}, both {cnt['b']*other}/{cnt['b']}; survivor is the cycle O->D'->O'->D->O: {cyc} (source: 1,296; 81; 64/4; 256/16; 16/1)",
      len(st12)==12 and ntab==1296 and len(restr)==81 and (cnt['p']*other,cnt['p'],cnt['n']*other,cnt['n'],cnt['b']*other,cnt['b'])==(64,4,256,16,16,1) and cyc)

# 13. XOR forced at the fusion boundary (Fork, Dec 21 UI 12:35 AM; recovered passage SRC-1fdf0f09ab734d77, lines 251-317).
#     f(a,h), g(b,h) with a,b private, h shared and essential to both, independent variation over (a,b,h).
#     Claim: a nonconstant decoder D(f,g) independent of h must be XOR or its complement, and then f=F(a)^u(h), g=G(b)^u(h).
def fusion_check(A,Bn,H):
    dom_f=[(a,h) for a in range(A) for h in range(H)]; dom_g=[(b,h) for b in range(Bn) for h in range(H)]
    ess=lambda fn,P: any(fn[(p,h)]!=fn[(p,h2)] for p in range(P) for h in range(H) for h2 in range(H))
    bad=0; fields_ok=True; xor_cases=0
    fs=[dict(zip(dom_f,v)) for v in itertools.product([0,1],repeat=len(dom_f))]; fs=[f for f in fs if ess(f,A)]
    gs=[dict(zip(dom_g,v)) for v in itertools.product([0,1],repeat=len(dom_g))]; gs=[g for g in gs if ess(g,Bn)]
    for f in fs:
        for g in gs:
            for dt in itertools.product([0,1],repeat=4):
                D=lambda x,y:dt[2*x+y]
                out={(a,b,h):D(f[(a,h)],g[(b,h)]) for a in range(A) for b in range(Bn) for h in range(H)}
                if len(set(out.values()))<2: continue
                if any(out[(a,b,h)]!=out[(a,b,0)] for a in range(A) for b in range(Bn) for h in range(H)): continue
                if dt not in ((0,1,1,0),(1,0,0,1)): bad+=1; continue
                xor_cases+=1
                u={h:f[(0,h)]^f[(0,0)] for h in range(H)}
                fields_ok&= all(f[(a,h)]^u[h]==f[(a,0)] for a in range(A) for h in range(H)) and all(g[(b,h)]^u[h]==g[(b,0)] for b in range(Bn) for h in range(H))
    return bad,xor_cases,fields_ok
r1=fusion_check(2,2,2); r2=fusion_check(2,2,3); r3=fusion_check(3,2,2)
check(f"fusion: other surviving decoders {r1[0]},{r2[0]},{r3[0]}; XOR cases {r1[1]},{r2[1]},{r3[1]}, each with a common field u(h) (domains 2x2x2, 2x2x3, 3x2x2)",
      r1[0]==r2[0]==r3[0]==0 and min(r1[1],r2[1],r3[1])>0 and r1[2] and r2[2] and r3[2])

# 14. Only two interaction laws (recovered passage SRC-bd3053b6dc58b70a-Midnight-foundation-excerpts, line 396):
#     wires are endpoint pairs e_i+e_j in F2^n; a comparison is a binary alternating bilinear form on their span (the even vectors);
#     invariance under every renaming of endpoints leaves only silence and the parity of shared incidence.
def two_laws(n):
    basis=[(1<<0)|(1<<k) for k in range(1,n)]          # a basis of the even-weight vectors
    dim=n-1
    def coords(v):                                       # v even: v = sum c_k basis_k with c_k = bit k of v (k>=1)
        return [(v>>k)&1 for k in range(1,n)]
    evens=[v for v in range(2**n) if bin(v).count('1')%2==0]
    perms=list(itertools.permutations(range(n)))
    gens=[perms[1],tuple([1,0]+list(range(2,n)))] if n>2 else perms
    gens=[tuple(list(range(1,n))+[0]),tuple([1,0]+list(range(2,n)))]
    perm=lambda pm,v:sum(1<<pm[i] for i in range(n) if v>>i&1)
    found=[]
    for G in itertools.product([0,1],repeat=dim*dim):
        f=lambda u,v:sum(G[a*dim+b]*cu*cv for a,cu in enumerate(coords(u)) for b,cv in enumerate(coords(v)))%2
        if any(f(u,u) for u in basis) or any(f(basis[a],basis[b])!=f(basis[b],basis[a]) for a in range(dim) for b in range(dim)): continue
        if all(f(perm(pm,u),perm(pm,v))==f(u,v) for pm in gens for u in basis for v in basis):
            found.append(tuple(f(u,v) for u in evens for v in evens))
    silent=tuple(0 for u in evens for v in evens); parity=tuple(bin(u&v).count('1')%2 for u in evens for v in evens)
    return set(found)=={silent,parity}, len(found)
r14=[two_laws(n) for n in (3,4,5)]
check(f"only two invariant alternating comparisons on wires, n = 3, 4, 5 endpoints: {[x[1] for x in r14]} forms, equal to silence and shared-incidence parity: {[x[0] for x in r14]}", all(x[0] for x in r14))

# 15. Prime power means (Beal, Dec 21 UI 10:41 to 10:47; recovered passage SRC-da171fc326ab5903-Beal-arc.md, lines 700-712).
from fractions import Fraction as Fr
mean=lambda L,k:Fr(sum(x**k for x in L),len(L))
Aw=[1,2,3,4,5,6,7]; Bw=[1,1,2,2,2,4,4,4,4,4,6,6,6,7,7]
w_ok=[mean(Aw,k) for k in range(1,6)]==[mean(Bw,k) for k in range(1,6)]==[4,20,112,668,4144] and mean(Aw,6)-mean(Bw,6)==Fr(48,7) and mean(Aw,6)==Fr(184820,7) and mean(Bw,6)==26396
# bounded search at p=5: integer lists with entries 1..7, a 5-list and an m-list, 0<m<10, 5 does not divide m,
# with equal power means of degrees 1..4; the theorem says all entries must then be equal.
def msets(n,vals): return itertools.combinations_with_replacement(vals,n)
vals=range(1,8); P5={}
for L in msets(5,vals): P5.setdefault(tuple(mean(L,k) for k in range(1,5)),[]).append(L)
viol=0; checked=0
for m in (1,2,3,4,6,7,8,9):
    for Lm in msets(m,vals):
        checked+=1; key=tuple(mean(Lm,k) for k in range(1,5))
        for L5 in P5.get(key,[]):
            if len(set(L5))>1 or len(set(Lm))>1: viol+=1
rep10=sum(1 for L in msets(5,range(1,5)) if len(set(L))>1)   # p | m: a doubled 5-list matches every mean
check(f"prime power means: p=7, m=15 witness has equal means 4,20,112,668,4144 and sixth means 184820/7 vs 26396 (difference 48/7): {w_ok}; p=5 bounded search over {checked} m-lists with entries 1..7: {viol} counterexamples; doubling any of {rep10} nonconstant 5-lists evades it at m=10, as stated",
      w_ok and viol==0)

# 16. Quarter turn from two readings (THE-OPERATIONAL-SPINE §V): successor (a,b) -> (b, f(a,b)) for the 16 Boolean f;
#     requiring all four pairs on one cycle (bijective, reachable) leaves only f = 1 xor a: 00->01->11->10->00. Swap is bijective but splits.
one_cycle=[]; bij=[]
for ft in itertools.product([0,1],repeat=4):
    st=lambda a,b:(b,ft[2*a+b])
    img={st(a,b) for a in (0,1) for b in (0,1)}
    if len(img)==4:
        bij.append(ft); x=(0,0); orbit=[x]
        for _ in range(3): x=st(*x); orbit.append(x)
        if len(set(orbit))==4 and st(*orbit[-1])==(0,0): one_cycle.append(ft)
check(f"quarter turn: {len(bij)} bijective shift rules, single four-cycle only for f table {one_cycle} (f(a,b)=1 xor a); the swap (f=a) is bijective with split orbits",
      one_cycle==[(1,1,0,0)] and (0,0,1,1) in bij)

print(f"\n{sum(OK)} of {len(OK)} replays pass")
