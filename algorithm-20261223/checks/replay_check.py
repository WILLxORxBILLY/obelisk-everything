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

# 17. Entropy of future permissions, and entropy as orthogonal residual (3-studies/exchange-and-witnesses/exponential-29199/Read.md).
from math import log2
def h2(x): return 0.0 if x in (0,1) else -x*log2(x)-(1-x)*log2(1-x)
def ideal_of(X,m,le): return frozenset(y for y in range(m) for x in range(m) if (X>>x)&1 and le(y,x))
okL=okH=True
for m in range(1,5):
    for R in posets(m):
        le=lambda i,j:i==j or (i,j) in R
        P={}
        for X in range(2**m):
            J=ideal_of(X,m,le); P[J]=P.get(J,0)+Fr(1,2**m)
        for J,pr in P.items():
            mx=[x for x in J if not any((x,y) in R for y in J)]
            okL&= pr==Fr(1,2**(m-len(J)+len(mx)))
        H=-sum(float(pr)*log2(pr) for pr in P.values())
        Hf=sum(2**-sum(1 for y in range(m) if (x,y) in R) for x in range(m))
        okH&= abs(H-Hf)<1e-12
okT=True
for a in range(1,4):
    for b in range(1,4):
        m=a+b; R={(i,j) for i in range(a) for j in range(a,m)}; le=lambda i,j:i==j or (i,j) in R
        P={}
        for X in range(2**m):
            J=ideal_of(X,m,le); P[J]=P.get(J,0)+Fr(1,2**m)
        H=-sum(float(pr)*log2(pr) for pr in P.values())
        Z=lambda q:sum(float(pr)**q for pr in P.values())
        okT&= len(P)==2**a+2**b-1 and abs(H-(b+a*2**-b))<1e-12 and all(abs(Z(q)-((2**b-1)*2**(-b*q)+2**a*2**(-(a+b)*q)))<1e-12 for q in (0,0.5,1,2,3))
check("permission entropy: Pr(J)=2^-c(J), c=m-|J|+|max J|, and H(J)=sum over x of 2^-(number above x), on all 243 posets to 4 points; two-level orders give 2^a+2^b-1 records, H=b+a*2^-b and the stated spectrum Z(q)", okL and okH and okT)
# H(Y) = sum_i h2(p_i) I_i - DTC(X|Y); and at fair input H(Y)+DTC = 2 sum_i E||(1-R_i) e(Y)||^2 (R_i = projection onto functions of X_-i).
def decomp(Yf,ps):
    n=len(ps); xs=list(itertools.product([0,1],repeat=n))
    w={x:np.prod([ps[i] if x[i] else 1-ps[i] for i in range(n)]) for x in xs}
    PY=collections.Counter()
    for x in xs: PY[Yf(x)]+=w[x]
    HY=-sum(q*log2(q) for q in PY.values() if q>0)
    HXgY=-sum(w[x]*log2(w[x]/PY[Yf(x)]) for x in xs)
    I=[sum(w[x] for x in xs if Yf(x)!=Yf(x[:i]+(1-x[i],)+x[i+1:])) for i in range(n)]
    cond=sum((1-I[i])*h2(ps[i]) for i in range(n))
    DTC=HXgY-cond
    vals=sorted(PY); res=[]
    for i in range(n):
        tot=0.0
        for x in xs:
            x0,x1=x[:i]+(0,)+x[i+1:],x[:i]+(1,)+x[i+1:]
            ey=np.array([float(Yf(x)==v) for v in vals])
            ce=(1-ps[i])*np.array([float(Yf(x0)==v) for v in vals])+ps[i]*np.array([float(Yf(x1)==v) for v in vals])
            tot+=w[x]*float(np.sum((ey-ce)**2))
        res.append(tot)
    return HY,I,DTC,res
OR=lambda x:x[1]|x[2]
HY,I,DTC,_=decomp(OR,[0.5]*4)
okOR=abs(HY-0.811278)<1e-6 and abs(sum(I)-1)<1e-12 and abs(DTC-0.188722)<1e-6
okD=True; okP=True
rngp=np.random.default_rng(5)
for _ in range(60):
    n=int(rngp.integers(2,5)); tbl=rngp.integers(0,3,size=2**n)
    Yf=lambda x,tbl=tbl:int(tbl[int(''.join(map(str,x)),2)])
    ps=list(rngp.uniform(0.1,0.9,size=n))
    HY,I,DTC,res=decomp(Yf,ps)
    okD&= DTC>-1e-12 and abs(HY-(sum(h2(ps[i])*I[i] for i in range(n))-DTC))<1e-9
    okP&= all(abs(res[i]-2*ps[i]*(1-ps[i])*I[i])<1e-9 for i in range(n))
    HY,I,DTC,res=decomp(Yf,[0.5]*n)
    okP&= abs(HY+DTC-2*sum(res))<1e-9
check(f"entropy = sum h2(p_i) I_i - DTC with DTC >= 0; squared orthogonal residual = 2p(1-p)I; at fair input H(Y)+DTC = 2 sum of residuals; OR of two of four fair bits: H=0.811278, total influence 1, DTC=0.188722", okOR and okD and okP)
mins=all(min(b+(m-b)/2**b for b in range(1,m+1))<=(m-1).bit_length()+1 for m in range(2,200))
check("the fair entropy minimum at saturated width m is at most ceil(log2 m)+1 for m = 2..199 (logarithmic despite 2^m differences)", mins)

# 18. The cone chart as a picture of the test (Fork, Dec 21 UI 6:48 AM; recovered passage SRC-c88918d811690ab7, lines ~60-120).
#     Signed answer X = +-1, record R. d = |E X|, V = Var E[X|R], U = E Var(X|R): 1 = d^2+V+U, r^2 = d^2+U, 0 <= d <= r <= 1.
#     Cone r=d iff every attained record forces X (the test); cylinder r=1 iff E[X|R] is constant (record independent of X).
rngc=np.random.default_rng(11); okS=okCone=okCyl=True; nforced=nind=0
for _ in range(3000):
    k=int(rngc.integers(1,5)); joint=rngc.random((k,2))
    mode=rngc.integers(0,3)
    if mode==1:  # make every record value force X
        for r_ in range(k): joint[r_,int(rngc.integers(0,2))]=0
    if mode==2:  # make R independent of X
        px=rngc.random(); pr_=rngc.random(k); joint=np.outer(pr_,[px,1-px])
    joint/=joint.sum(); pR=joint.sum(1); xs_=np.array([1.0,-1.0])
    EX=float((joint*xs_).sum()); cm=(joint*xs_).sum(1)/np.where(pR>0,pR,1)
    V=float((pR*(cm-EX)**2).sum()); U=float((pR*(1-cm**2)).sum()); d=abs(EX); r=(d*d+U)**0.5
    okS&= abs(d*d+V+U-1)<1e-12 and d<=r+1e-12 and r<=1+1e-12
    forced=all(min(joint[i])<1e-15 for i in range(k) if pR[i]>0)
    okCone&= (abs(r-d)<1e-9)==forced; nforced+=forced
    indep=np.allclose(cm[pR>0],EX)
    okCyl&= (abs(r-1)<1e-9)==indep; nind+=indep
# the delta table for one binary answer with bias p
okT=True
for pp in [Fr(1,3),Fr(1,5),Fr(2,7),Fr(1,2),Fr(9,10)]:
    m=1-2*pp; dl=1-m*m
    W=[[1-pp,pp],[pp,1-pp]]; W2=[[sum(W[i][k_]*W[k_][j] for k_ in range(2)) for j in range(2)] for i in range(2)]
    okT&= dl==4*pp*(1-pp) and all((Fr(int(i==j))-W2[i][j])==dl/2*(1 if i==j else -1) for i in range(2) for j in range(2))
    okT&= (1-W2[0][0])==dl/2                       # failed reconstructed return
    okT&= abs(h2(float(pp))-1)<1e-12 if dl==1 else h2(float(pp))<1
check(f"cone chart: 1=d^2+V+U and 0<=d<=r<=1 always; cone r=d exactly when every record forces the answer ({nforced} cases); cylinder r=1 exactly when the record is independent ({nind} cases); I-W^2=(delta/2)[[1,-1],[-1,1]], failed return delta/2, delta=1 exactly at maximum entropy", okS and okCone and okCyl and okT)

# 19. When future participation determines geometry (3-studies/exchange-and-witnesses/metric-29078/Read.md), finite case.
#     Random finite machines with real readouts; X = distinct future profiles (words up to length L); A = prefix by a.
#     Check: (1) no pair coalesces under repetition  <=>  (2) A maps X onto X  <=>  (3) A preserves the sup distance
#     <=>  (4) some positive inner product on V = span(X - X) is preserved by every action.
rngg=np.random.default_rng(3); agree=0; trials=0; both_kinds=[0,0]
for _ in range(400):
    n=int(rngg.integers(2,6)); acts_=2
    perm_mode=rngg.random()<0.5
    delta_=[(rngg.permutation(n) if perm_mode else rngg.integers(0,n,size=n)) for _ in range(acts_)]
    readout=rngg.integers(-2,3,size=n).astype(float)
    L=2*n; words=[w for k in range(L+1) for w in itertools.product(range(acts_),repeat=k)]
    def run(st,w):
        for a in w: st=delta_[a][st]
        return st
    prof=lambda st:tuple(readout[run(st,w)] for w in words)
    X=sorted({prof(st) for st in range(n)})
    rep={prof(st):st for st in range(n)}
    Aon=[{x:prof(delta_[a][rep[x]]) for x in X} for a in range(acts_)]
    c1=all(len(set(Aon[a].values()))==len(X) for a in range(acts_))           # injective on finite X  <=> no coalescence
    c2=all(set(Aon[a].values())==set(X) for a in range(acts_))
    sup=lambda x,y:max(abs(u-v) for u,v in zip(x,y))
    c3=all(abs(sup(Aon[a][x],Aon[a][y])-sup(x,y))<1e-12 for a in range(acts_) for x in X for y in X)
    # (4): build the group generated on X if all actions permute X, average the Gram form over it; else test invertibility on V
    D=np.array([np.subtract(x,X[0]) for x in X[1:]]) if len(X)>1 else np.zeros((0,len(words)))
    if D.shape[0]==0: c4=True
    else:
        Bv=np.linalg.svd(D)[2][:np.linalg.matrix_rank(D)]          # orthonormal basis rows of V
        def matA(a):
            imgs=np.array([np.subtract(Aon[a][x],Aon[a][X[0]]) for x in X[1:]])
            co=np.linalg.lstsq(D@Bv.T,imgs@Bv.T,rcond=None)[0]          # V-coordinates map (row convention)
            return co
        Ms=[matA(a) for a in range(acts_)]
        if all(abs(np.linalg.det(M_))>1e-9 for M_ in Ms):
            G=np.eye(len(Bv)); frontier=[np.eye(len(Bv))]; group=[np.eye(len(Bv))]
            for _ in range(200):
                new=[]
                for g_ in frontier:
                    for M_ in Ms:
                        h_=g_@M_
                        if not any(np.allclose(h_,q_) for q_ in group): group.append(h_); new.append(h_)
                if not new or len(group)>500: break
                frontier=new
            G=sum(g_@g_.T for g_ in group)
            c4=len(group)<=500 and all(np.allclose(M_@G@M_.T,G) for M_ in Ms)
        else: c4=False
    trials+=1; agree+= c1==c2==c3==c4; both_kinds[int(c1)]+=1
check(f"finite case of the geometry criterion: no coalescence, onto, distance-preserving and invariant inner product agree in {agree} of {trials} random machines ({both_kinds[1]} with all four, {both_kinds[0]} with none)", agree==trials and min(both_kinds)>0)

# 20. Backreaction: the transfer theorem (3-studies/otherness/invariant-crosscheck/two_histories/Synthesis.md, lines 318-351).
#     Edge changes delta on a graph; boundary b = B delta (odd endpoints); silent = delta is a cut B^T r (no closed return changes).
#     A transfer from u to v can be silent iff L r = e_u + e_v is solvable over F2 (L = B B^T).
def connected(n,E):
    seen={0}; st=[0]
    while st:
        x=st.pop()
        for (a,b) in E:
            for (p_,q_) in ((a,b),(b,a)):
                if p_==x and q_ not in seen: seen.add(q_); st.append(q_)
    return len(seen)==n
ngraphs=npat=nchoice=nforced=nsilent=0; agree_T=True
for n in range(2,6):
    allE=list(itertools.combinations(range(n),2))
    for mask in range(1,2**len(allE)):
        E=[allE[i] for i in range(len(allE)) if mask>>i&1]
        if not connected(n,E): continue
        ngraphs+=1; npat+=2**len(E)
        cuts={tuple(int((a in S_)!=(b in S_)) for (a,b) in E) for k in range(n+1) for S_ in itertools.combinations(range(n),k)}
        bnd=lambda d:frozenset(v for v in range(n) if sum(d[i] for i,(a,b) in enumerate(E) if v in (a,b))%2)
        silent_b={bnd(c) for c in cuts}
        for u,v in itertools.combinations(range(n),2):
            nchoice+=1; sil=frozenset((u,v)) in silent_b
            nsilent+=sil; nforced+=not sil
            # the Laplacian test
            L=np.array([[ (sum(1 for e in E if i in e) if i==j else int((min(i,j),max(i,j)) in E)) %2 for j in range(n)] for i in range(n)])
            bvec=np.zeros(n,int); bvec[u]=bvec[v]=1
            solv=any(np.array_equal(L.dot(np.array(r_))%2,bvec) for r_ in itertools.product([0,1],repeat=n))
            agree_T&= solv==sil
# four frames: K4, 6 edges, 4,096 ordered pairs of edge assignments, return pattern = parities of the 4 triangles
E4=list(itertools.combinations(range(4),2)); tris=list(itertools.combinations(range(4),3))
ret=lambda a:tuple(sum(a[E4.index(e)] for e in itertools.combinations(t,2))%2 for t in tris)
same=sum(1 for a in itertools.product([0,1],repeat=6) for b_ in itertools.product([0,1],repeat=6) if ret(a)==ret(b_))
# complete graphs: even n>=4 every pair forced, odd n every pair silent-possible
kn=True
for n in range(3,10):
    Ln=np.array([[ (n-1)%2 if i==j else 1 for j in range(n)] for i in range(n)])
    img={tuple(Ln.dot(np.array(r_))%2) for r_ in itertools.product([0,1],repeat=n)}
    pair_silent=tuple(1 if i in (0,1) else 0 for i in range(n)) in img
    kn&= pair_silent==(n%2==1)
check(f"transfer theorem: {ngraphs} connected graphs on 2-5 vertices, {npat} edge patterns, {nchoice} graph/endpoint choices, {nforced} force a changed cycle, {nsilent} permit a silent route, Laplacian test agrees with cuts: {agree_T}; four frames {same} of 4,096 pairs keep the return pattern; complete graphs 3..9: silent pair exactly for odd n: {kn} (source: 771, 55,894, 7,521, 1,842, 5,679; 512)",
      (ngraphs,npat,nchoice,nforced,nsilent,same)==(771,55894,7521,1842,5679,512) and agree_T and kn)
# Fork XIV (recovered passage SRC-1d550a35ee745fa0, lines ~773-788): one shift chosen once vs chosen afresh, shifts 1 or 2, equal weight
fixed=collections.Counter(2*s_ for s_ in (1,2)); ind=collections.Counter(a+b for a in (1,2) for b in (1,2))
check(f"history shows in two-step statistics only: fixed shift {dict((k,Fr(v,2)) for k,v in fixed.items())}, fresh shifts {dict((k,Fr(v,4)) for k,v in ind.items())} (source: 1/2,0,1/2 and 1/4,1/2,1/4)",
      fixed[2]*2==2*1 and fixed[3]==0 and Fr(fixed[4],2)==Fr(1,2) and (Fr(ind[2],4),Fr(ind[3],4),Fr(ind[4],4))==(Fr(1,4),Fr(1,2),Fr(1,4)))

# 21. Sibling walkthrough derivations, checked independently (agent-written on other branches, Dec 24; not record):
#     OBL DERIVATION steps 17 and 20, FRAMEWORK steps 19 and 21.
rngs=np.random.default_rng(21); ok_link=ok_meet=ok_kick=ok_forget=True
X=np.array([[0,1],[1,0]]); Zm=np.diag([1,-1])
for _ in range(500):
    f=rngs.normal(size=(2,2)); f/=np.linalg.norm(f)
    rho1=f@f.T; rho2=f.T@f; link=np.linalg.det(f)
    gap=lambda r:(np.trace(r))**2-(np.trace(r@X))**2-(np.trace(r@Zm))**2
    ok_link&= abs(gap(rho1)-4*link**2)<1e-12 and abs(gap(rho2)-4*link**2)<1e-12
    u=rngs.normal(size=2); v=rngs.normal(size=2)
    g=np.array([[u[a]*v[a^b] for b in (0,1)] for a in (0,1)])          # b becomes other(a,b)
    ok_meet&= abs(np.linalg.det(g)-u[0]*u[1]*(v[0]**2-v[1]**2))<1e-12
    for sgn in (1,-1):                                                  # side 2 forced on X: v0 = sgn*v1
        vv=np.array([1.0,sgn]); h=np.array([[u[a]*vv[a^b] for b in (0,1)] for a in (0,1)])
        u_after=np.array([u[0],sgn*u[1]])                               # side 1 takes the sign
        ok_kick&= np.allclose(h,np.outer(u_after,vv)) and abs(np.linalg.det(h))<1e-12
    t,xx,zz=1.0,rngs.uniform(-.5,.5),rngs.uniform(-.5,.5)
    ok_forget&= abs((t*t-zz*zz)-((t*t-xx*xx-zz*zz)+xx*xx))<1e-12       # dropping the X lean adds x^2 to the gap
check("meeting algebra: each side's gap = 4*link^2; a meeting b->other(a,b) on unlinked sides gives link = u0*u1*(v0^2-v1^2); a side forced on X stays unchanged and the other side takes its sign (acts back); forgetting the X lean raises the gap by x^2",
      ok_link and ok_meet and ok_kick and ok_forget)
# symmetry is recovery: Q recoverable from R iff Q is fixed by every permutation fixing R (all Q, R on 4 points)
sym_ok=True
for Rt in itertools.product(range(3),repeat=4):
    G_=[pm for pm in itertools.permutations(range(4)) if all(Rt[pm[i]]==Rt[i] for i in range(4))]
    for Qt in itertools.product(range(2),repeat=4):
        rec=all(Qt[i]==Qt[j] for i in range(4) for j in range(4) if Rt[i]==Rt[j])
        inv=all(Qt[pm[i]]==Qt[i] for pm in G_ for i in range(4))
        sym_ok&= rec==inv
# cost = number of ANDs: 3-input functions with 0, 1, 2 products (XOR and constants free)
aff=[tuple((c^(a&1&x)^((a>>1)&1&y)^((a>>2)&1&z)) for x in (0,1) for y in (0,1) for z in (0,1)) for a in range(8) for c in (0,1)]
aff=[a_ for a_ in aff]
A0={tuple(v) for v in aff}
A1={tuple(l0[i]^(l1[i]&l2[i]) for i in range(8)) for l0 in aff for l1 in aff for l2 in aff}
prods={tuple(l1[i]&l2[i] for i in range(8)) for l1 in aff for l2 in aff}
A2=set()
for g_ in prods:                                   # the second product may take the first product as an input
    ext=[tuple(l[i]^(c_&g_[i]) for i in range(8)) for l in aff for c_ in (0,1)]
    for l0 in ext:
        for l3 in ext:
            for l4 in ext: A2.add(tuple(l0[i]^(l3[i]&l4[i]) for i in range(8)))
A2|=A1
check(f"symmetry is recovery on 4 points (all R with 3 values, all binary Q): {sym_ok}; 3-input cost by products: {len(A0)} free, {len(A1-A0)} one, {len(A2-A1)} two, {256-len(A2)} more (sibling: 16, 112, 128, 0)",
      sym_ok and (len(A0),len(A1-A0),len(A2-A1),256-len(A2))==(16,112,128,0))

print(f"\n{sum(OK)} of {len(OK)} replays pass")
