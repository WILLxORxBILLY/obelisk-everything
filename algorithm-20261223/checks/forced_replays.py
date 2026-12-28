"""The record's open replays, settled as .obl judgments (Dec 28, mine). Run from a scratch folder:
python3 -I forced_replays.py. Every object is built from the core words: other (XOR), change (AND), the comparison
form B and the turn T_a(x) = x + B(a,x)a. Each result is a covers, force or compile judgment on an explicit bank of
cases. Nothing from the collection is run; the constructions are rebuilt from the sources' text."""
import itertools, os, sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from obl_core import Bank, other, change, record, covers, force

def bits(x,n): return [(x>>i)&1 for i in range(n)]
def num(b): return sum(v<<i for i,v in enumerate(b))
def matvec(M,v): return [sum(change([M[i][j]],[v[j]])[0] for j in range(len(v)))%2 for i in range(len(M))]
def matmul(A,B): return [[sum(A[i][k]&B[k][j] for k in range(len(B)))%2 for j in range(len(B[0]))] for i in range(len(A))]
def madd(A,B): return [[a^b for a,b in zip(r,s)] for r,s in zip(A,B)]
def tr(A): return [list(r) for r in zip(*A)]
def mkey(A): return tuple(tuple(r) for r in A)
def compile_classes(N,view,T):
    """compile: first-appearance partition refinement of range(N) from view under the transforms T."""
    cls=view[:]
    while True:
        sig=[(cls[x],)+tuple(cls[t[x]] for t in T) for x in range(N)]
        first={}; new=[first.setdefault(s,len(first)) for s in sig]
        if len(set(new))==len(set(cls)): return new
        cls=new

print("== 1. order-rank: 512 register maps for 256 address actions (3-studies/exchange-and-witnesses/earlier/order-rank/space.md)")
# d=4, k=2: W = R + R^mates, B pairs a_i with b_i. m = 2^(d-k) = 4 fibres, indexed by b. Compact register E = R + R* + Y,
# dim 8 = m/2 + k = 4 cells. Y has basis e_b (b in F2^2), L e_b = b, J a symplectic form on Y with L J L^T = 0.
k,m=2,4
fib=[(0,0),(1,0),(0,1),(1,1)]
L=[[fib[c][r] for c in range(m)] for r in range(k)]
cands=[]
for J in itertools.product([0,1],repeat=6):
    Jm=[[0]*m for _ in range(m)]; it=iter(J)
    for i in range(m):
        for j in range(i+1,m): Jm[i][j]=Jm[j][i]=next(it)
    det_ok=len({mkey([matvec(Jm,bits(v,m))]) for v in range(16)})==16
    if det_ok and matmul(matmul(L,Jm),tr(L))==[[0]*k for _ in range(k)]: cands.append(Jm)
J=cands[0]
print("symplectic forms J on Y with L J L^T = 0:",len(cands),"| using the first")
def q(row): return sum(J[p][r]&row[p]&row[r] for p in range(m) for r in range(p+1,m))%2   # quadratic refinement of J
def chosen_C(F):               # strict upper part of F J F^T, diagonal q(F_i): the chosen lift of F
    G=matmul(matmul(F,J),tr(F)); C=[[0]*k for _ in range(k)]
    for i in range(k):
        C[i][i]=q(F[i])
        for j in range(i+1,k): C[i][j]=G[i][j]
    return C
def T_apply(F,C,v):            # T_{F,C}(a,t,y) = (a + F y + C t, t, y + J F^T t)
    a,t,y=v[:k],v[k:2*k],v[2*k:]
    a2=other(other(a,matvec(F,y)),matvec(C,t)); y2=other(y,matvec(J,matvec(tr(F),t)))
    return a2+t+y2
def compose(g,h):              # (F,C)(G,D) = (F+G, C+D+F J G^T)
    (F,C),(G,D)=g,h; return (madd(F,G),madd(madd(C,D),matmul(matmul(F,J),tr(G))))
Fs=[[list(r) for r in zip(*[bits(f,2) for f in col])] for col in itertools.product(range(4),repeat=m)]
gens=[(F,chosen_C(F)) for F in Fs]
seen={(mkey(F),mkey(C)):(F,C) for F,C in gens}; frontier=list(seen.values())
while frontier:
    nxt=[]
    for g in frontier:
        for h in gens:
            for x in (compose(g,h),compose(h,g)):
                key=(mkey(x[0]),mkey(x[1]))
                if key not in seen: seen[key]=x; nxt.append(x)
    frontier=nxt
group=list(seen.values())
labels=[x+[0]*k+[1 if fib.index(tuple(b))==c else 0 for c in range(m)] for x in [bits(i,2) for i in range(4)] for b in fib]
def addr(v): return v[:k]+matvec(L,v[2*k:])           # pi on labels: (a, t + L y), here t = 0
bank=Bank(group)
action=[tuple(tuple(addr(T_apply(F,C,l))) for l in labels) for F,C in bank.cases]
fullmap=[tuple(tuple(T_apply(F,C,bits(v,8))) for v in range(256)) for F,C in bank.cases]
bound=all(C[i][i]==q(F[i]) for F,C in group for i in range(k)) and all(madd(C,tr(C))==matmul(matmul(F,J),tr(F)) for F,C in group)
print("every product keeps C_ii = q(F_i) and C + C^T = F J F^T, a set of 256 x 2 = 512 pairs:",bound)
print("closure of the chosen lifts:",len(group),"maps | distinct address actions:",len(set(action)),
      "| all 256 functions W/R -> R reached:",len(set(action))==4**m)
ok,info=covers(action,fullmap)
print(("prove" if ok else "refute"),"covers(address action, full register map)",
      "" if ok else f"  least collision {info}")
fib_sizes={}
for w in set(action): fib_sizes.setdefault(sum(1 for a in action if a==w),0); fib_sizes[sum(1 for a in action if a==w)]+=1
print("fibre sizes over the 256 actions:",fib_sizes,"(2 lifts each: the Residual Register Theorem, 2^C(k,2) = 2 for k = 2)")
hidden=[F_C[1][0][1] for F_C in bank.cases]
print("force(address action, hidden shear bit C_12) is free on every fibre:",
      all(force(action,w,hidden)[0]=="free" for w in set(action)))
ok2,_=covers(record(action,hidden),fullmap)
print(("prove" if ok2 else "refute"),"covers((address action, C_12), full register map): one added bit repairs it")
# which single probe vector exposes the hidden bit? the central shear moves a by (t2, t1)
reveal=[v for v in range(256) if covers(record(action,[tuple(T_apply(F,C,bits(v,8))) for F,C in bank.cases]),fullmap)[0]]
print("probe vectors v whose reading T(v) repairs the record:",len(reveal),"of 256; all have t != 0:",
      all(bits(v,8)[k:2*k]!=[0,0] for v in reveal),"| every v with t != 0 works:",
      len(reveal)==sum(1 for v in range(256) if bits(v,8)[k:2*k]!=[0,0]))
print("-- the residual group in general: cocycle span of the chosen lifts, 2^C(k,2) by k")
def residual_bits(k,m):
    # cocycle c(F,G) = C(F)+C(G)+C(F+G)+F J G^T for elementary F,G (one row, one column); its span is the residual group
    import random
    Jm=[[0]*m for _ in range(m)]
    for i in range(0,m,2): Jm[i][i+1]=Jm[i+1][i]=1
    def qq(row): return sum(Jm[p][r]&row[p]&row[r] for p in range(m) for r in range(p+1,m))%2
    def CC(F):
        G=matmul(matmul(F,Jm),tr(F)); C=[[0]*k for _ in range(k)]
        for i in range(k):
            C[i][i]=qq(F[i])
            for j in range(i+1,k): C[i][j]=G[i][j]
        return C
    els=[]
    for i in range(k):
        for c in range(m):
            F=[[0]*m for _ in range(k)]; F[i][c]=1; els.append(F)
    span={mkey([[0]*k for _ in range(k)])}
    for F in els:
        for G in els:
            c=madd(madd(madd(CC(F),CC(G)),CC(madd(F,G))),matmul(matmul(F,Jm),tr(G)))
            span|={mkey(madd([list(r) for r in s],c)) for s in span}
    return len(span)
print([(k_,m_,residual_bits(k_,m_)) for k_,m_ in [(1,8),(2,4),(2,16),(3,8),(4,16)]],"(k, fibres, residual maps): 1, 2, 2, 8, 64")

print("== 2. typing-01a290db: the 48 admissible maps and their common 16 classes (3-studies/exchange-and-witnesses/typing-01a290db/Report.md, sections 1 and 6; Verify.md)")
# digits 0,1,2,3 = is, neither, is not, both; p = 1 XOR (d mod 2), s = floor(d/2); rails (p+s, s); digit 1 is zero
def ps(d): return (1^(d%2), d//2)
def rails(d): p,s_=ps(d); return [(p+s_)%2, s_]
def from_rails(r): return next(d for d in range(4) if rails(d)==list(r))
def to_vec(v): return sum((rails(d) for d in v),[])
def to_dig(x): return tuple(from_rails(x[2*i:2*i+2]) for i in range(len(x)//2))
def braid(v,i):            # adjacent crossing (x,y) -> (2x-y, x) mod 4
    v=list(v); x,y=v[i],v[i+1]; v[i],v[i+1]=(2*x-y)%4,x; return tuple(v)
def B6(x,y): return sum(x[2*i]&y[2*i+1] ^ x[2*i+1]&y[2*i] for i in range(3))%2
T3=list(itertools.product(range(4),repeat=3)); V=[bits(i,6) for i in range(64)]
def as_matrix(f):          # f on digit triples; check it is linear in rails and return its matrix
    cols=[to_vec(f(to_dig(bits(1<<j,6)))) for j in range(6)]
    M=[[cols[j][i] for j in range(6)] for i in range(6)]
    lin=all(to_vec(f(to_dig(x)))==matvec(M,x) for x in V)
    return M,lin
s12,l12=as_matrix(lambda v:braid(v,0)); s23,l23=as_matrix(lambda v:braid(v,1))
g=matmul(s23,s12); P=matmul(g,matmul(g,g))
I6=[[int(i==j) for j in range(6)] for i in range(6)]
N=madd(I6,P)
pres=lambda M:all(B6(matvec(M,x),matvec(M,y))==B6(x,y) for x in V for y in V)
print("both crossings are linear in the rails:",l12 and l23,"| P = g^3 is an involution, not I:",matmul(P,P)==I6 and P!=I6,
      "| P preserves B:",pres(P),"| (the crossings themselves do not preserve this B:",not pres(s12) and not pres(s23),")")
kerN=[x for x in V if matvec(N,x)==[0]*6]
print("dim ker N:",len(kerN).bit_length()-1)
# all self-adjoint maps with image in ker N: sums of the rank-one maps v -> B(a,v) a for a in ker N
def rank1(a): return [[a[i]&B6(bits(1<<j,6),a) for j in range(6)] for i in range(6)]
span={mkey([[0]*6 for _ in range(6)])}
for a in kerN:
    R1=rank1(a); span|={mkey(madd([list(r) for r in X],R1)) for X in span}
span=[[list(r) for r in X] for X in span]
print("self-adjoint maps with image in ker N:",len(span),"(source: 1,024)")
adm=[X for X in span if matmul(X,X)==N and matmul(X,P)==X]
print("admissible maps (X^2 = N = I + P and X P = X):",len(adm),"(source: 48) | each is self-adjoint for B:",
      all(B6(matvec(X,x),y)==B6(x,matvec(X,y)) for X in adm for x in V for y in V),"| image = ker N:",all(len({tuple(matvec(X,x)) for x in V})==16 and all(matvec(N,matvec(X,x))==[0]*6 for x in V) for X in adm))
def Pi(x): return other(other(x,matvec(matmul(g,g),x)),matvec(matmul(matmul(g,g),matmul(g,g)),x))
Qv=[tuple(Pi(x)[:2]) for x in V]
print("Pi(v) is a uniform triple on all 64 states:",all(Pi(x)[0:2]==Pi(x)[2:4]==Pi(x)[4:6] for x in V))
lam=[((ps(to_dig(x)[0])[0]+ps(to_dig(x)[1])[0])%2,(ps(to_dig(x)[1])[0]+ps(to_dig(x)[2])[0])%2) for x in V]
def perm(M): return [num(matvec(M,x)) for x in V]
# inverses of the crossings, as permutations of the 64 states
p12,p23=perm(s12),perm(s23); p12i=[p12.index(i) for i in range(64)]; p23i=[p23.index(i) for i in range(64)]
qcls=[{q:i for i,q in enumerate(sorted(set(Qv)))}[q] for q in Qv]
parts=set(); results=[]
for X in adm:
    T=[p12,p23,p12i,p23i,perm(X)]
    cls=compile_classes(64,qcls,T)
    rec_Ql=record(Qv,lam); rec_X=[tuple(matvec(X,x)) for x in V]
    a,_=covers(rec_Ql,cls); b,_=covers(cls,rec_Ql); c,_=covers(rec_X,rec_Ql); d,_=covers(rec_Ql,rec_X)
    parts.add(tuple(sorted(tuple(x for x in range(64) if cls[x]==c_) for c_ in set(cls))))
    results.append((len(set(cls)),a and b,c and d))
print("compile(states, view Q, transforms {s12, s23, their inverses, X}): class counts over the 48 maps:",sorted({r[0] for r in results}),
      "| one common partition for all 48:",len(parts)==1)
print("prove covers((Q, lambda), classes) and covers(classes, (Q, lambda)) for all 48:",all(r[1] for r in results),
      "| prove covers(Xv, (Q, lambda)) and covers((Q, lambda), Xv) for all 48:",all(r[2] for r in results))
one=[compile_classes(64,[{q:i for i,q in enumerate(sorted(set(record(Qv,[l[j] for l in lam]))))}[q] for q in record(Qv,[l[j] for l in lam])],[p12,p23,p12i,p23i]) for j in (0,1)]
print("refute: (Q, one link) is stable under the braids, for each link: it has",[len(set(record(Qv,[l[j] for l in lam]))) for j in (0,1)],
      "classes, and refinement under the braids alone splits them to",[len(set(c)) for c in one])

print("== 3. odd-routing: the 32 and 64 witness counts and the quaternion history (3-studies/computation/odd-routing/README.md; definitions read from Proof.lean)")
# labels 0,A,B,C = 0,1,2,3 with XOR. F is zero on idle input, the common name on a match, the third name on active disagreement.
def F4(p,q): return 0 if p==0 or q==0 else (p if p==q else p^q)
def route(y,x): return x if y==0 else F4(y,x)
def Rr(x): return route(1,route(2,x))
def chi(x,y): return int(x!=0 and y!=0 and x!=y)
def total(w):                          # head is the latest letter
    t=0
    for a in reversed(w): t^=a
    return t
def h(g,w):
    acc=0; t=0
    for a in reversed(w): acc^=chi(t,g(a)); t^=a
    return acc
ID=lambda x:x
def even(w): return (total(w),h(ID,w),h(Rr,w),h(lambda x:Rr(Rr(x)),w))
def one(w): return (even(w),h(lambda x:route(1,x),w))
def allSix(w): return (even(w),h(lambda x:route(1,x),w),h(lambda x:route(2,x),w),h(lambda x:route(3,x),w))
def compact(w): return (total(w),h(ID,w),h(Rr,w))
words=[list(w) for n in range(0,8) for w in itertools.product(range(4),repeat=n)]
bank=Bank(words)
E_,O_,A_,C_=[bank.read(f) for f in (even,one,allSix,compact)]
ok,info=covers(E_,O_)
print("words through length 7:",bank.N,"|",("prove" if ok else "refute"),"covers(even, one)",
      "" if ok else f"least collision {words[info[0]]} vs {words[info[1]]}", "| even[1,1] = even[2,2]:",even([1,1])==even([2,2]),"and one differs:",one([1,1])!=one([2,2]))
for name,rec,tgt in [("compact, even",C_,E_),("(compact, h_A), one",record(C_,bank.read(lambda w:h(lambda x:route(1,x),w))),O_),
                     ("(compact, h_A, h_B), allSix",record(C_,bank.read(lambda w:h(lambda x:route(1,x),w)),bank.read(lambda w:h(lambda x:route(2,x),w))),A_)]:
    ok,_=covers(rec,tgt); print(("prove" if ok else "refute"),f"covers({name})")
print("distinct values on these words: even",len(set(E_)),"| one",len(set(O_)),"| allSix",len(set(A_)),"(so exact records need 4, 5 and 6 bits)")
# the witness family, read as data from Proof.lean
WIT={(0,0,0,0):[],(1,0,0,0):[3,2,1],(0,1,0,0):[3,3,2,2,1,1],(1,1,0,0):[2,3,1],(0,0,1,0):[3,3,1,1],(1,0,1,0):[2,3,2,2,1],
     (0,1,1,0):[2,2],(1,1,1,0):[3,2,2,2,1],(0,0,0,1):[3,3,2,2],(1,0,0,1):[2,3,1,1,1],(0,1,0,1):[1,1],(1,1,0,1):[3,2,1,1,1],
     (0,0,1,1):[2,2,1,1],(1,0,1,1):[3,3,2,3,1],(0,1,1,1):[3,3],(1,1,1,1):[3,3,3,2,1]}
def witness(v,i,j,a,b): return [v]+WIT[(i,j,a,b)]
reach=all(compact(witness(v,i,j,a,b))==(v,i,j) and h(lambda x:route(1,x),witness(v,i,j,a,b))==a and h(lambda x:route(2,x),witness(v,i,j,a,b))==b
          for v in range(4) for i in (0,1) for j in (0,1) for a in (0,1) for b in (0,1))
fam32=[witness(v,i,j,a,0) for v in range(4) for i in (0,1) for j in (0,1) for a in (0,1)]
fam64=[witness(v,i,j,a,b) for v in range(4) for i in (0,1) for j in (0,1) for a in (0,1) for b in (0,1)]
print("each witness reaches its (v,i,j) record and its two odd answers:",reach,
      "| targets pairwise distinct: 32 under one:",len({one(w) for w in fam32})==32,"64 under allSix:",len({allSix(w) for w in fam64})==64)
print("third parity = XOR of the first two on every word:",all(h(lambda x:route(3,x),w)==h(lambda x:route(1,x),w)^h(lambda x:route(2,x),w)
      and h(lambda x:Rr(Rr(x)),w)==h(ID,w)^h(Rr,w) for w in words))
# the history group: letters act on the 16 compact records; the group they generate, and its type
recs=sorted(set(C_))
def act(a,r):
    t,h1,h2=r; return (t^a,h1^chi(t,a),h2^chi(t,Rr(a)))
gens=[tuple(recs.index(act(a,r)) for r in recs) for a in (1,2,3)]
welldef=all(compact([a]+w)==act(a,compact(w)) for w in words[:2000] for a in range(4))
grp={tuple(range(16))}; fr=[tuple(range(16))]
while fr:
    nx=[]
    for p_ in fr:
        for g_ in gens:
            c_=tuple(g_[p_[i]] for i in range(16))
            if c_ not in grp: grp.add(c_); nx.append(c_)
    fr=nx
grp=sorted(grp)
regular=all(len({p_[i] for p_ in grp})==16 for i in range(16)) and len(grp)==16
def mul(p_,q_): return tuple(p_[q_[i]] for i in range(16))
e=tuple(range(16)); order=lambda p_:next(n for n in range(1,17) if (lambda r:r)(__import__('functools').reduce(lambda acc,_:mul(acc,p_),range(n),e))==e)
orders=sorted(order(p_) for p_ in grp)
centre=[z for z in grp if all(mul(z,x)==mul(x,z) for x in grp)]
squares={mul(x,x) for x in grp}
# explicit Q8 x C2 as pairs (quaternion unit, bit); quaternion units as (sign, letter) with letters 1,i,j,k
QM={('1','1'):(1,'1'),('1','i'):(1,'i'),('1','j'):(1,'j'),('1','k'):(1,'k'),('i','1'):(1,'i'),('i','i'):(-1,'1'),('i','j'):(1,'k'),('i','k'):(-1,'j'),
    ('j','1'):(1,'j'),('j','i'):(-1,'k'),('j','j'):(-1,'1'),('j','k'):(1,'i'),('k','1'):(1,'k'),('k','i'):(1,'j'),('k','j'):(-1,'i'),('k','k'):(-1,'1')}
QC=[(s_,l_,b_) for s_ in (1,-1) for l_ in '1ijk' for b_ in (0,1)]
def qmul(x,y): s_,l_=QM[(x[1],y[1])]; return (x[0]*y[0]*s_,l_,x[2]^y[2])
iso=False
for ims in itertools.product(grp,repeat=3):          # images of i, j and the central bit
    imap={(1,'1',0):e}; fr=[(1,'1',0)]
    gq=[((1,'i',0),ims[0]),((1,'j',0),ims[1]),((1,'1',1),ims[2])]
    good=True
    while fr and good:
        nx=[]
        for x in fr:
            for gx,gi in gq:
                y=qmul(x,gx); im=mul(imap[x],gi)
                if y in imap:
                    if imap[y]!=im: good=False; break
                else: imap[y]=im; nx.append(y)
            if not good: break
        fr=nx
    if good and len(imap)==16 and len(set(imap.values()))==16 and all(imap[qmul(x,y)]==mul(imap[x],imap[y]) for x in QC for y in QC):
        iso=True; break
print("record update is a function of (record, letter):",welldef,"| the letters generate",len(grp),"permutations of the 16 records, acting regularly:",regular)
print("element orders:",{o:orders.count(o) for o in sorted(set(orders))},"| centre size:",len(centre),"| distinct squares:",len(squares),
      "| an explicit isomorphism with Q8 x C2 found:",iso)

print("== 4. clock-free Single Orbit Theorem: the four-wire report against the cell, and the criterion on the reports (3-studies/exchange-and-witnesses/clock-free/Grid.md)")
# rows y = j/D, D = (3^n - 1)/2; test t reads y_t = {3^t y}; wires y, y+1/2, -y, 1/2-y mod 1, each binned by floor(9 {.})
def report(a,D):            # y_t = a/D exactly, with 0 < a < D
    return (9*a//D, 9*((2*a+D)%(2*D))//(2*D), 9*((-a)%D)//D, 9*((D-2*a)%(2*D))//(2*D))
def cellv(a,D): return 18*a//D
for n in (3,5,7):
    D=(3**n-1)//2; rows=list(range(1,D))
    rep=[[report(pow(3,t,D)*j%D,D) for t in range(n)] for j in rows]
    cel=[[cellv(pow(3,t,D)*j%D,D) for t in range(n)] for j in rows]
    equiv=all(covers([r[t] for r in rep],[c[t] for c in cel])[0] and covers([c[t] for c in cel],[r[t] for r in rep])[0] for t in range(n))
    agree=0; total_=0
    for mask in range(1<<n):
        S=[t for t in range(n) if mask>>t&1]
        cov={t for t in S}|{(t+1)%n for t in S}
        ident,_=covers([tuple(r[t] for t in S) for r in rep],rows)
        agree+=(ident==(len(cov)>=n-1)); total_+=1
    print(f"n={n}: D={D}, {D-1} rows | report and cell determine each other at every test: {equiv} | "
          f"covers(reports at S, row) exactly when |S u (S+1)| >= n-1: {agree} of {total_} subsets")
n=33; D=(3**n-1)//2
seed=12345; sample=[]
for _ in range(3000):
    seed=(seed*6364136223846793005+1442695040888963407)%(1<<64); sample.append(1+seed%(D-1))
ok33=all(covers([report(pow(3,t,D)*j%D,D) for j in sample],[cellv(pow(3,t,D)*j%D,D) for j in sample])[0] and
         covers([cellv(pow(3,t,D)*j%D,D) for j in sample],[report(pow(3,t,D)*j%D,D) for j in sample])[0] for t in range(n))
print(f"n=33, D={D}: on 3,000 sampled rows, report and cell determine each other at all 33 tests: {ok33}")

print("== 5. descent-3e80-ports, sections 4 and 5: the coherent algebra of the named moves, computed directly (3-studies/exchange-and-witnesses/descent-3e80-ports/Proof.md)")
# Model: n sites in Z/4, exactly one site of the other parity; frame t -> +-t + c factored out. A named edge (pivot p, q)
# acts when the parities differ: (a, b) -> (2a - b, a) mod 4. Sensors report equality of their endpoints.
import numpy as np
from math import comb
def frame_rep(s): return min(tuple((sg*v+c)%4 for v in s) for sg in (1,-1) for c in range(4))
def descent_model(n,E,piv,S):
    X=sorted({frame_rep(s) for s in itertools.product(range(4),repeat=n) if sum(v%2 for v in s) in (1,n-1)})
    idx={x:i for i,x in enumerate(X)}
    def step(s,e):
        p,q=piv[e]
        if s[p]%2==s[q]%2: return None
        t=list(s); t[p]=(2*s[p]-s[q])%4; t[q]=s[p]; return idx[frame_rep(tuple(t))]
    mv=[[step(x,e) for x in X] for e in E]
    view=[tuple(int(x[a]==x[b]) for a,b in S)+tuple(int(m[i] is None) for m in mv) for i,x in enumerate(X)]
    return X,mv,view
def classical_classes(X,mv,view):
    first={}; cls=[first.setdefault(v,len(first)) for v in view]
    while True:
        sig=[(cls[i],)+tuple(None if m[i] is None else cls[m[i]] for m in mv) for i in range(len(X))]
        first={}; new=[first.setdefault(s_,len(first)) for s_ in sig]
        if len(set(new))==len(set(cls)): return new
        cls=new
def coherent_blocks(X,mv,view,rng):
    """Commutant of {P_e, P_e*, sensor projectors}: matrices constant on components of the pair graph
    (u,v) ~ (P_e u, P_e v) (both legal), and zero on components that contain a pair with different answers."""
    M=len(X); parent=list(range(M*M))
    def find(a):
        while parent[a]!=a: parent[a]=parent[parent[a]]; a=parent[a]
        return a
    for m in mv:
        for u in range(M):
            if m[u] is None: continue
            for v in range(M):
                if m[v] is None: continue
                a,b=find(u*M+v),find(m[u]*M+m[v])
                if a!=b: parent[a]=b
    bad=set(); comps={}
    for u in range(M):
        for v in range(M):
            r_=find(u*M+v); comps.setdefault(r_,[]).append((u,v))
            if view[u]!=view[v]: bad.add(r_)
    basis=[]
    for r_,pairs in comps.items():
        if r_ in bad: continue
        Y=np.zeros((M,M))
        for u,v in pairs: Y[u,v]=1
        basis.append(Y)
    commutative=all(np.array_equal(A@B,B@A) for A in basis for B in basis)
    Y=sum(rng.random()*(A+A.T) for A in basis)
    ev=np.sort(np.linalg.eigvalsh(Y))
    blocks_=[]; run=1
    for a_,b_ in zip(ev,ev[1:]):
        if abs(b_-a_)<1e-7: run+=1
        else: blocks_.append(run); run=1
    blocks_.append(run)
    return sorted(blocks_),len(basis),commutative
import random
def exact_blocks(X,mv,view,seed=1):
    """Exact block orders: the commutant's orbit basis has integer structure constants. If a generic symmetric element
    has r distinct integer eigenvalues (proposed by floating point, each verified as an exact root of the exact minimal
    polynomial), its Lagrange idempotents are the primitive idempotents of the commutant, and their traces are the
    block orders, in exact rational arithmetic."""
    M=len(X); parent=list(range(M*M))
    def find(x):
        while parent[x]!=x: parent[x]=parent[parent[x]]; x=parent[x]
        return x
    for m in mv:
        for u in range(M):
            if m[u] is None: continue
            for v in range(M):
                if m[v] is None: continue
                p,q=find(u*M+v),find(m[u]*M+m[v])
                if p!=q: parent[p]=q
    comps={}; bad=set()
    for u in range(M):
        for v in range(M):
            r_=find(u*M+v); comps.setdefault(r_,[]).append((u,v))
            if view[u]!=view[v]: bad.add(r_)
    keys=[k for k in comps if k not in bad]; idx={k:i for i,k in enumerate(keys)}; r=len(keys)
    B=[np.zeros((M,M),dtype=np.int64) for _ in keys]
    for k in keys:
        for u,v in comps[k]: B[idx[k]][u,v]=1
    orbit_of=np.full((M,M),-1)
    for k in keys:
        for u,v in comps[k]: orbit_of[u,v]=idx[k]
    rep=[comps[k][0] for k in keys]
    # (i) every move maps its legal set onto itself, so its range projection equals its domain projection; then a
    # matrix commutes with all moves, adjoints and sensor tests exactly when it is constant on pair components and zero
    # on components that pair different answers. (ii) Check directly that each orbit matrix commutes with all of them.
    for m in mv:
        dom={u for u in range(M) if m[u] is not None}
        if {m[u] for u in dom}!=dom: return None,'a move does not map its legal set onto itself'
    for m in mv:
        inv={m[u]:u for u in range(M) if m[u] is not None}
        legal=[u for u in range(M) if m[u] is not None]; rng_=list(inv)
        for Bi in B:
            BP=np.zeros_like(Bi); PB=np.zeros_like(Bi); BPt=np.zeros_like(Bi); PtB=np.zeros_like(Bi)
            BP[:,legal]=Bi[:,[m[v] for v in legal]]; PB[rng_,:]=Bi[[inv[u] for u in rng_],:]
            BPt[:,rng_]=Bi[:,[inv[v] for v in rng_]]; PtB[legal,:]=Bi[[m[u] for u in legal],:]
            if not (np.array_equal(BP,PB) and np.array_equal(BPt,PtB)): return None,'an orbit matrix fails to commute'
    ans=np.array([view[u] for u in range(M)],dtype=object)
    for t in range(len(view[0])):
        d=np.array([view[u][t] for u in range(M)])
        for Bi in B:
            if not np.array_equal(Bi*d[:,None],Bi*d[None,:]): return None,'an orbit matrix fails to commute with a test'
    STATS['commutant verified']+=1
    def coords(A):            # express a matrix in the orbit basis, exactly; None if it is not in the span
        c=[int(A[rep[i]]) for i in range(r)]
        R=sum(ci*Bi for ci,Bi in zip(c,B)) if r else np.zeros((M,M),dtype=np.int64)
        return c if np.array_equal(R,A) else None
    # structure constants and commutativity, exactly
    struct={}
    for i in range(r):
        for j in range(r):
            P=B[i]@B[j]; c=coords(P)
            if c is None: return None,'not closed'
            struct[(i,j)]=c
    comm=all(struct[(i,j)]==struct[(j,i)] for i in range(r) for j in range(r))
    trace=[int(np.trace(Bi)) for Bi in B]
    rng=random.Random(seed)
    for attempt in range(6):
        cY=[0]*r
        for i in range(r):
            t=rng.randint(1,10**6); cY[i]+=t
            j=keys.index(find(rep[i][1]*M+rep[i][0])) if find(rep[i][1]*M+rep[i][0]) in idx else None
            if j is not None: cY[j]+=t          # symmetric: add the transpose orbit
        mul=lambda x,y:[sum(Fr(x[i])*y[j]*struct[(i,j)][k] for i in range(r) if x[i] for j in range(r) if y[j]) for k in range(r)]
        one=coords(np.eye(M,dtype=np.int64))
        # minimal polynomial of Y by Krylov in the r-dimensional algebra
        powers=[[Fr(v) for v in one]]
        while True:
            nxt=mul(powers[-1],cY); powers.append(nxt)
            A=[list(p) for p in powers]
            # rank test by elimination
            rows=[row[:] for row in A]; rank=0; cols=r
            piv_rows=[]
            mat=[row[:] for row in rows]
            # solve: is the last power a combination of the earlier ones?
            m_=len(mat)-1
            # Gaussian elimination on columns of the system sum a_i powers_i = powers_m
            aug=[[mat[i][k] for i in range(m_)]+[mat[m_][k]] for k in range(r)]
            pr=0; pivc=[]
            for c in range(m_):
                p=next((i for i in range(pr,r) if aug[i][c]!=0),None)
                if p is None: continue
                aug[pr],aug[p]=aug[p],aug[pr]
                for i in range(r):
                    if i!=pr and aug[i][c]!=0:
                        f=aug[i][c]/aug[pr][c]; aug[i]=[x-f*y for x,y in zip(aug[i],aug[pr])]
                pivc.append(c); pr+=1
            consistent=all(aug[i][m_]==0 for i in range(pr,r))
            if consistent:
                coef=[Fr(0)]*m_
                for i,c in enumerate(pivc): coef[c]=aug[i][m_]/aug[i][c]
                deg=m_; break
        if deg!=r: continue                     # not generic: eigenvalues collide
        poly=[-c for c in coef]+[Fr(1)]          # t^deg - sum coef_i t^i
        # candidate eigenvalues from floating point, then each verified as an exact root of the exact minimal polynomial
        Yfull=sum(int(c)*Bi for c,Bi in zip(cY,B))
        cand=sorted({int(round(x)) for x in np.linalg.eigvalsh(Yfull.astype(float))})
        roots=[t for t in cand if sum(c*t**i for i,c in enumerate(poly))==0]
        if len(roots)!=r: return None,'does not split over the integers'
        blocks=[]
        for lam in roots:
            E=[Fr(v) for v in one]
            for mu in roots:
                if mu==lam: continue
                YmI=[cY[k]-mu*one[k] for k in range(r)]
                E=[x/(lam-mu) for x in mul(E,YmI)]
            d=sum(e*tr for e,tr in zip(E,trace))
            blocks.append(d)
        return sorted(blocks),('commutative' if comm else 'NOT commutative')
    return None,'no generic element found'
from fractions import Fraction as Fr
import collections as _col
STATS=_col.Counter()
EXACT=[0,0]
rng=np.random.default_rng(7)
def case(n,E,S,piv=None):
    piv=piv or {e:e for e in E}
    X,mv,view=descent_model(n,E,piv,S)
    N=len(set(classical_classes(X,mv,view)))
    bl,dimc,comm=coherent_blocks(X,mv,view,rng)
    xb,status=exact_blocks(X,mv,view)
    exact_ok=(xb is not None and status=='commutative' and [int(d) for d in xb]==bl and all(d.denominator==1 for d in xb))
    EXACT[0]+=1; EXACT[1]+=exact_ok
    return len(X),N,bl,dimc,comm and exact_ok
path5=[(0,1),(1,2),(2,3),(3,4)]
for name,E,S in [("1-2-3-4-5, sensor 1-2",path5,[(0,1)]),("same plus 3-5, sensor 1-2",path5+[(2,4)],[(0,1)]),
                 ("same plus 3-5, sensor moved to 2-3",path5+[(2,4)],[(1,2)])]:
    nX,N,bl,dimc,comm=case(5,E,S)
    print(f"n=5 {name}: |X|={nX}, classical predictive states {N}, coherent block orders {bl}, commutant dimension {dimc}, multiplicity one: {comm}")
print("source table: 1-2-3-4-5 gives 10 states and orders 10,10,10,10; plus 3-5 gives 10 states and orders 10,10,20; the sensor on 2-3 gives one order-40 block")
# all connected graphs on 5 sites up to isomorphism, every sensor set, pivots in both orders
allE=list(itertools.combinations(range(5),2)); seen=set(); graphs=[]
for mask in range(1,1<<10):
    E=[allE[i] for i in range(10) if mask>>i&1]
    adj={i:set() for i in range(5)}
    for a,b in E: adj[a].add(b); adj[b].add(a)
    st=[0]; vis={0}
    while st:
        x=st.pop()
        for y in adj[x]-vis: vis.add(y); st.append(y)
    if len(vis)<5: continue
    canon=min(tuple(sorted(tuple(sorted((p[a],p[b]))) for a,b in E)) for p in itertools.permutations(range(5)))
    if canon in seen: continue
    seen.add(canon); graphs.append(list(canon))
cases=0; okall=True; worst=[]
for E in graphs:
    for flip in (False,True):
        piv={e:((e[1],e[0]) if flip else e) for e in E}
        for k in range(len(E)+1):
            for S in itertools.combinations(E,k):
                nX,N,bl,dimc,comm=case(5,E,list(S),piv)
                r=(N//5).bit_length()-1; kk=5-2-r
                upper=N*comb(kk,kk//2) if r>=1 else 5*max(comb(4,j) for j in range(0,5,2))
                ok=comm and sum(bl)==nX and all(b%N==0 for b in bl) and N==5*2**r and N<=max(bl)<=upper
                okall&=ok; cases+=1
                if not ok: worst.append((E,S,flip,N,bl))
print(f"all {len(graphs)} connected 5-site graphs up to isomorphism, every sensor set, both pivot orders: {cases} cases | "
      f"multiplicity one, block orders summing to |X|, each a multiple of N, and N <= D <= N*C(k,floor(k/2)) (rank 0: n*max even C(n-1,j)) in all: {okall}")
def stem_clique(n,r):
    k=n-2-r; E=[(i,i+1) for i in range(r+1)]
    rest=list(range(r+2,n)); clique=[r+1]+rest
    E+= [tuple(sorted(p)) for p in itertools.combinations(clique,2)] if k>0 else []
    return E
for n in (5,6,7):
    for r in range(1,n-1):
        k=n-2-r; S=[(i,i+1) for i in range(r)]
        Ep=[(i,i+1) for i in range(n-1)]
        _,Np,blp,_,cp=case(n,Ep,S)
        _,Nc,blc,_,cc=case(n,stem_clique(n,r),S)
        want_c=sorted(n*2**r*comb(k,j) for j in range(k+1))
        print(f"n={n} r={r}: path N={Np}, D={max(blp)} (= N: {max(blp)==Np}, {len(blp)} blocks = 2^k: {len(blp)==2**k}) | "
              f"stem+clique N={Nc}, D={max(blc)} (= N*C(k,floor(k/2)) = {Nc*comb(k,k//2)}: {max(blc)==Nc*comb(k,k//2)}), "
              f"orders N*C(k,j) for j = 0..k: {blc==want_c} | multiplicity one: {cp and cc}")
for n in (5,6,7):
    _,Nt,blt,_,_=case(n,[(i,i+1) for i in range(n-1)],[])
    _,Nk,blk,_,_=case(n,list(itertools.combinations(range(n),2)),[])
    best=n*max(comb(n-1,j) for j in range(0,n,2))
    print(f"n={n} rank 0: tree N={Nt}, D={max(blt)} (= n: {max(blt)==n}) | complete graph N={Nk}, D={max(blk)} (= n * max over even j of C(n-1,j) = {best}: {max(blk)==best})")
print(f"exact check: in {EXACT[1]} of {EXACT[0]} computed cases the orbit matrices are verified to commute with every move, adjoint and test ({STATS['commutant verified']} cases), the commutant is commutative, a generic element has distinct integer eigenvalues, and the traces of its exact idempotents equal the block orders above")
print("n=12, rank 1 (not computed here: |X| = 12,288): the formula gives N = 24 and N*C(9,4) =",24*comb(9,4),"(source: 24 and 3,024)")

print("== 6. gravity-signed-queries: the headline numbers and the sharp construction (3-studies/gravity-and-charge/gravity-signed-queries/signed.tex); the necessity proof is not checked")
import math
p=math.sqrt(0.5)
Lstar=2*math.atan(p**0.5)                      # 1 - k/D = tan^4(L/2) at k = D/2
print(f"k = D/2: two-sign threshold 2*atan(2^(-1/4)) = {Lstar:.9f}, arccos(3 - 2*sqrt 2) = {math.acos(3-2*math.sqrt(2)):.9f} (source 1.398370329), "
      f"one sign pi/4, ratio {Lstar/(math.pi/4):.5f} (source 1.78046)")
# the two forms of the criterion agree: p <= tan^2(L/2)  <=>  cos L <= (1-p)/(1+p), on a grid of p and L
agree=all((pp<=math.tan(L/2)**2+1e-12)==(math.cos(L)<=(1-pp)/(1+pp)+1e-12) for pp in [i/50 for i in range(1,50)] for L in [j*math.pi/400 for j in range(1,200)])
print("1 - k/D <= tan^4(L/2) agrees with cos L <= (1 - p)/(1 + p), p = sqrt(1 - k/D), on a 49 x 199 grid:",agree)
# the construction: orthonormal b0 (outside the k-space), g0, g1, g2 (inside); Psi_+- as on page 2
def construction(pp,m,y):
    A,B=math.sqrt((1+pp)/2),math.sqrt((1-pp)/2); d=m%2
    b0,g0,g1,g2=np.eye(4)
    f=A*b0+B*g0; u=-B*b0+A*g0
    psi0=A*f+B*u
    psis=[A*(math.cos(m*y)*f+sg*math.sin(m*y)*g1)+B*(math.cos(d*y)*u+sg*math.sin(d*y)*g2) for sg in (1,-1)]
    return psi0,psis,A,B,d
ok_c=True
for pp in (0.3,math.sqrt(0.5),0.9):
    for m in (2,3,4,5):
        A,B=math.sqrt((1+pp)/2),math.sqrt((1-pp)/2); d=m%2
        # smallest root of cos(m y) = (1-p)/(1+p) cos(d y) on [0, pi/(2m)] by bisection
        g=lambda y:math.cos(m*y)-(1-pp)/(1+pp)*math.cos(d*y); lo,hi=0.0,math.pi/(2*m)
        for _ in range(200):
            mid=(lo+hi)/2
            if g(mid)>0: lo=mid
            else: hi=mid
        psi0,psis,_,_,_=construction(pp,m,lo)
        ok_c&=abs(psi0[0]-pp)<1e-12 and abs(np.linalg.norm(psi0)-1)<1e-12
        ok_c&=all(abs(ps[0])<1e-9 and abs(np.linalg.norm(ps)-1)<1e-12 for ps in psis)
        ok_c&=all(abs(ps[0]-(A*A*math.cos(m*y)-B*B*math.cos(d*y)))<1e-12 for y in (0.1,0.2) for ps in construction(pp,m,y)[1])
print("the construction: Psi_0 = p b0 + sqrt(1-p^2) g0, unit states, bad amplitude A^2 cos(my) - B^2 cos(dy), and zero at y_* for both signs (p in 0.3, 0.71, 0.9; m = 2..5):",ok_c)

print("== 7. loops-01a2915b: the least possible order is 64 (3-studies/exchange-and-witnesses/loops-01a2915b/Report.md)")
# E = F^I C^j, I, j mod 4, C F C^-1 = F^-1:  (I,j)(I',j') = (I + (-1)^j I', j + j').  a = I mod 2, b = j mod 2, r = floor(I/2).
def solve_f2(rows,nvar):
    """rows: list of (mask, rhs) over F2. Returns True if the affine system is consistent."""
    piv={}
    for m,c in rows:
        while m:
            hb=m.bit_length()-1
            if hb in piv: pm,pc=piv[hb]; m^=pm; c^=pc
            else: piv[hb]=(m,c); break
        if not m and c: return False
    return True
class Grp:
    def __init__(s,els,mul,proj):
        s.els=els; s.n=len(els); s.ix={g:i for i,g in enumerate(els)}
        s.T=[[s.ix[mul(g,h)] for h in els] for g in els]; s.proj=proj
    def is_group(s):
        assoc=all(s.T[s.T[x][y]][z]==s.T[x][s.T[y][z]] for x in range(s.n) for y in range(s.n) for z in range(s.n))
        e=[x for x in range(s.n) if all(s.T[x][y]==y and s.T[y][x]==y for y in range(s.n))]
        inv=bool(e) and all(any(s.T[x][y]==e[0] for y in range(s.n)) for x in range(s.n))
        return assoc and inv
Eels=[(I,j) for j in range(4) for I in range(4)]
Emul=lambda g,h:((g[0]+(-1)**g[1]*h[0])%4,(g[1]+h[1])%4)
E16=Grp(Eels,Emul,lambda g:g)
aE=lambda e:e[0]%2; bE=lambda e:e[1]%2; rE=lambda e:e[0]//2
def lift_exists(G):
    # eta: G -> F2 with eta(gh) = eta(g) + eta(h) + b(g) a(h), all on the projection to E
    rows=[((1<<G.T[x][y])^(1<<x)^(1<<y), bE(G.proj(G.els[x]))&aE(G.proj(G.els[y]))) for x in range(G.n) for y in range(G.n)]
    return solve_f2(rows,G.n)
def requirement2(G,obstruction=True):
    """A common binary 2-cocycle w on G with w = b u r + d(alpha) on the preimage of H = ker a, and w = d(beta) on the
    preimage of J = ker(a+b)."""
    n=G.n; W=lambda x,y:x*n+y; Hs=[x for x in range(n) if aE(G.proj(G.els[x]))==0]; Js=[x for x in range(n) if (aE(G.proj(G.els[x]))+bE(G.proj(G.els[x])))%2==0]
    A={x:n*n+i for i,x in enumerate(Hs)}; Bv={x:n*n+len(Hs)+i for i,x in enumerate(Js)}
    rows=[]
    for x in range(n):
        for y in range(n):
            xy=G.T[x][y]
            for z in range(n):
                rows.append(((1<<W(y,z))^(1<<W(xy,z))^(1<<W(x,G.T[y][z]))^(1<<W(x,y)),0))
    for x in Hs:
        for y in Hs:
            m=(1<<W(x,y))^(1<<A[x])^(1<<A[y])^(1<<A[G.T[x][y]])
            rows.append((m,(bE(G.proj(G.els[x]))&rE(G.proj(G.els[y]))) if obstruction else 0))
    for x in Js:
        for y in Js:
            rows.append(((1<<W(x,y))^(1<<Bv[x])^(1<<Bv[y])^(1<<Bv[G.T[x][y]]),0))
    return solve_f2(rows,n*n+len(Hs)+len(Js))
print("E (order 16) is a group:",E16.is_group(),"| a lift eta exists on E:",lift_exists(E16),"(source: none, the kernel theorem a_no_lift)")
# the order-32 extension: (i, j, t), product adds i and j and adds b(g)a(h) to the t bits; projection I = i + 2t
E32els=[(i,j,t) for t in range(2) for j in range(4) for i in range(4)]
E32mul=lambda g,h:((g[0]+h[0])%4,(g[1]+h[1])%4,(g[2]+h[2]+(g[1]%2)*(h[0]%2))%2)
E32p=lambda g:((g[0]+2*g[2])%4,g[1])
E32=Grp(E32els,E32mul,E32p)
hom=all(E32p(E32mul(g,h))==Emul(E32p(g),E32p(h)) for g in E32els for h in E32els)
print("order-32 extension: a group:",E32.is_group(),"| projection is a homomorphism onto E:",hom and {E32p(g) for g in E32els}==set(Eels),
      "| eta = t is a lift:",all(E32mul(g,h)[2]==(g[2]+h[2]+bE(E32p(g))*aE(E32p(h)))%2 for g in E32els for h in E32els),
      "| a lift exists (solved):",lift_exists(E32))
r2_32=requirement2(E32)
print("requirement 2 on the order-32 extension, solved over F2 (1,056 unknowns, 33,280 equations):",r2_32,"(source: order 32 fails)",
      "| control, the same system without the b u r term:",requirement2(E32,obstruction=False))
# the source's certificate: c = [k|k|l] + [k|l|h] + [l|h|h] with h=12, k=28, l=15, d=8 in the encoding i + 4j + 16t
enc=lambda g:g[0]+4*g[1]+16*g[2]; dec={enc(g):g for g in E32els}
h_,k_,l_,d_=dec[12],dec[28],dec[15],dec[8]
m32=E32mul
def bd3(x,y,z):
    out={}
    for c_ in ((y,z),(m32(x,y),z),(x,m32(y,z)),(x,y)): out[c_]=out.get(c_,0)^1
    return {c_ for c_,v in out.items() if v}
chain=[(k_,k_,l_),(k_,l_,h_),(l_,h_,h_)]
bdry=set()
for c_ in chain: bdry^=bd3(*c_)
Hcyc={(k_,k_),(h_,h_)}; Jcyc={(d_,l_),(l_,d_)}
inH=lambda g:aE(E32p(g))==0; inJ=lambda g:(aE(E32p(g))+bE(E32p(g)))%2==0
print("projections of h, k, l, d:",[E32p(x)[0]+4*E32p(x)[1] for x in (h_,k_,l_,d_)],"(source 12, 14, 15, 8)",
      "| k^2 = h^2 = d:",m32(k_,k_)==m32(h_,h_)==d_,"| k l = l h:",m32(k_,l_)==m32(l_,h_),"=",enc(m32(k_,l_)),"(source 11) | d l = l d:",m32(d_,l_)==m32(l_,d_))
print("boundary of the chain = H cycle + J cycle:",bdry==Hcyc|Jcyc,"| H cycle inside H:",all(inH(x) and inH(y) for x,y in Hcyc),
      "J cycle inside J:",all(inJ(x) and inJ(y) for x,y in Jcyc),"| b u r pairs to",sum(bE(E32p(x))*rE(E32p(y)) for x,y in Hcyc)%2,"on the H cycle (source 1)")
# the order-64 extension: (g, v), K(g,h) = b(g)(s(h)+t(h)) + (t(g)+u(g)) a(h), s = floor(i/2), u = floor(j/2)
def K(g,h): return ((g[1]%2)*(h[0]//2+h[2])+(g[2]+g[1]//2)*(h[0]%2))%2
E64els=[(g,v) for v in range(2) for g in E32els]
E64mul=lambda x,y:(m32(x[0],y[0]),(x[1]+y[1]+K(x[0],y[0]))%2)
E64p=lambda x:E32p(x[0])
E64=Grp(E64els,E64mul,E64p)
central=all(E64mul(x,((0,0,0),1))==E64mul(((0,0,0),1),x) for x in E64els)
onto=hom and {E64p(x) for x in E64els}==set(Eels)
lift64=all(E64mul(x,y)[0][2]==(x[0][2]+y[0][2]+bE(E64p(x))*aE(E64p(y)))%2 for x in E64els for y in E64els)
Hs64=[x for x in E64els if aE(E64p(x))==0]
req2_64=all((x[1]+y[1]+E64mul(x,y)[1])%2==bE(E64p(x))*rE(E64p(y)) for x in Hs64 for y in Hs64)
print("order-64 extension: a group:",E64.is_group(),"| binary kernel central:",central,"| onto E:",onto,"| eta = t is a lift:",lift64,
      "| requirement 2 with w = 0, alpha = v on H, beta = 0 on J (d v = b u r on H):",req2_64)
print("so: no lift on E (order 16); order 32 forces the extension above (the source's divisibility argument), which fails requirement 2;",
      "order 64 meets both. The least order is 64:", (not lift_exists(E16)) and (not r2_32) and E64.is_group() and lift64 and req2_64)

print("== 8. record-optimum: the last three-qubit crossing t3 (3-studies/exchange-and-witnesses/01a2820c-untracked-v7/record-optimum/Crossing.md)")
from decimal import Decimal as Dm, getcontext
from fractions import Fraction as Fr
getcontext().prec=50
fS=(0,1,4,11,24,45,60,55,112)
def Tj(t): return [comb(8,j)*t**j*(1-t)**(8-j) for j in range(9)]
def Q3(t):                       # the stated exact three-qubit law, pair units (README, "The exact law")
    T=Tj(t); r=t/(1-t)
    D=lambda s:7*(T[0]+T[8])/(1-7*s)**2-(T[2]+T[6])/s**2+15*T[4]/(1-3*s)**2
    s=Dm(1)/18
    if D(s)<0:
        lo,hi=Dm(1)/18,Dm(1)/8
        for _ in range(170):
            mid=(lo+hi)/2
            if D(mid)<0: lo=mid
            else: hi=mid
        s=(lo+hi)/2
    b=min(s,2*r/(1+14*r))
    z=[1-7*b,Dm(1)/8,b,Dm(1)/8,(1-3*s)/5,Dm(1)/8,s,Dm(1)/8,1-7*s]
    return sum(T[j]/z[j] for j in range(9))-1
def Sst(t): return sum(f*T for f,T in zip(fS,Tj(t)))
gap=lambda t:Q3(t)-Sst(t)
lo,hi=Dm(1)/5,Dm(1)/4
print("Q - S at t = 0.01, 0.1, 1/5:",[str(gap(Dm(x)))[:10] for x in ("0.01","0.1","0.2")],"all positive:",all(gap(Dm(x))>0 for x in ("0.01","0.1","0.2")),
      "| at 1/4:",str(gap(Dm("0.25")))[:10],"negative:",gap(Dm("0.25"))<0)
for _ in range(170):
    mid=(lo+hi)/2
    if gap(mid)>0: lo=mid
    else: hi=mid
print("crossing t3 =",str((lo+hi)/2)[:18],"| inside the stated bracket (0.2448655773068, 0.2448655773069):",Dm("0.2448655773068")<lo and hi<Dm("0.2448655773069"))
def bernstein(coeffs,a,b_):      # coefficients c_k of p(x) = sum c_k x^k; Bernstein coefficients on [a, b_]
    n=len(coeffs)-1
    # substitute x = a + (b_-a) u, then convert the power basis in u to Bernstein
    pu=[Fr(0)]*(n+1)
    for k,c in enumerate(coeffs):
        for i in range(k+1): pu[i]+=c*comb(k,i)*a**(k-i)*(b_-a)**i
    return [sum(Fr(comb(j,i),comb(n,i))*pu[i] for i in range(j+1)) for j in range(n+1)]
# below 1/5: (7T1 + 6T2 + 2 sqrt(7 T0 T2) - S) (1+r)^8 / r = 76 + 56 r - sum_{j>=3} C(8,j) f_j r^(j-1), for r in (0, 1/4]
poly=[Fr(76),Fr(56)]+[Fr(-comb(8,j)*fS[j]) for j in range(3,9)]
bz=bernstein(poly,Fr(0),Fr(1,4))
print("below 1/5: the coefficients 76, 56 and -C(8,j) f_j; all Bernstein coefficients on r in [0, 1/4] positive:",all(c>0 for c in bz),
      "| the simple row is below the optimum on a grid:",all(Q3(Dm(k)/200)>=7*Tj(Dm(k)/200)[1]+6*Tj(Dm(k)/200)[2]+2*(7*Tj(Dm(k)/200)[0]*Tj(Dm(k)/200)[2]).sqrt()-Dm("1e-30") for k in range(1,41)))
# between 1/5 and 1/4: S' > 43 by exact Bernstein coefficients; S(1/4) = 917/128 > 7
Spoly=[Fr(0)]*9
for j,f in enumerate(fS):
    for i in range(9-j):         # C(8,j) t^j (1-t)^(8-j)
        Spoly[j+i]+=f*comb(8,j)*comb(8-j,i)*(-1)**i
dS=[k*Spoly[k] for k in range(1,9)]
bd=bernstein(dS,Fr(1,5),Fr(1,4))
S14=sum(c*Fr(1,4)**k for k,c in enumerate(Spoly))
print("S' on [1/5, 1/4]: least Bernstein coefficient",float(min(bd)),"> 43:",min(bd)>43,"| S(1/4) =",S14,"> 7:",S14>7,
      "| |dQ/dt| < 38 on a grid of [1/5, 1/4]:",all(abs((Q3(Dm(k)/400+Dm("1e-12"))-Q3(Dm(k)/400))/Dm("1e-12"))<38 for k in range(80,101)))

# The bracket, in exact rational arithmetic. Crossing.md: Q(t) is the minimum over 1/18 <= s <= 1/8 of
# H_t(s) = sum_j T_j / z_j(s) - 1. Every term is convex in s there (z_j linear and positive; b = min(s, c) enters only
# through max(T0/(1-7s), T0/(1-7c)) and max(T2/s, T2/c)), so H_t is convex. Upper bound: Q(t) <= H_t(s0) for any s0.
# Lower bound: Q(t) >= H_t(s0) - |g| * 5/72 for a subgradient g at s0 (on the branch s0 < c, g = D(s0)).
def H_exact(t,s):
    T=[comb(8,j)*t**j*(1-t)**(8-j) for j in range(9)]; r=t/(1-t); c=2*r/(1+14*r); b=min(s,c)
    z=[1-7*b,Fr(1,8),b,Fr(1,8),(1-3*s)/5,Fr(1,8),s,Fr(1,8),1-7*s]
    return sum(T[j]/z[j] for j in range(9))-1, c, T
def D_exact(T,s): return 7*(T[0]+T[8])/(1-7*s)**2-(T[2]+T[6])/s**2+15*T[4]/(1-3*s)**2
def S_exact(t): return sum(f*comb(8,j)*t**j*(1-t)**(8-j) for j,f in enumerate(fS))
def s_root(t):                   # the D-root by Decimal bisection, then made an exact rational point
    tD=Dm(t.numerator)/Dm(t.denominator); T=Tj(tD)
    D=lambda s:7*(T[0]+T[8])/(1-7*s)**2-(T[2]+T[6])/s**2+15*T[4]/(1-3*s)**2
    lo,hi=Dm(1)/18,Dm(1)/8
    for _ in range(170):
        mid=(lo+hi)/2
        if D(mid)<0: lo=mid
        else: hi=mid
    return Fr(str(lo))
t_lo,t_hi=Fr("0.2448655773068"),Fr("0.2448655773069")
s1=s_root(t_hi); Hhi,c_hi,_=H_exact(t_hi,s1)
upper_ok=(Fr(1,18)<=s1<=Fr(1,8)) and Hhi<S_exact(t_hi)
s0=s_root(t_lo); Hlo,c_lo,Tlo=H_exact(t_lo,s0); g=D_exact(Tlo,s0)
lower_ok=(Fr(1,18)<=s0<c_lo) and Hlo-abs(g)*Fr(5,72)>S_exact(t_lo)
# Uniqueness on [1/5, 1/4], exactly: (a) D(0.11)/((1-t)^8 r^4) = 7(u^2-2)/(1-7s)^2 - 28u/s^2 + 1050/(1-3s)^2 with
# u = r^2 + r^-2 is a convex quadratic in u, negative at both ends of u's range, so the minimizer lies above 0.11;
# (b) c = 2r/(1+14r) >= 1/9 > 0.11, so b >= 0.11 there; (c) then every z_j lies in [0.11, 0.23], and since c is the
# unconstrained minimizer of T0/(1-7b) + T2/b, the envelope argument gives |dQ/dt| <= 8(1/0.11 - 1/0.23) < 38 < 43 < S'.
s11=Fr(11,100)
quad=lambda u:7*(u*u-2)/(1-7*s11)**2-28*u/s11**2+1050/(1-3*s11)**2
u_ends=[Fr(1,4)**2+Fr(4)**2,Fr(1,3)**2+Fr(3)**2]
a_ok=all(quad(u)<0 for u in u_ends) and 7/(1-7*s11)**2>0
b_ok=Fr(2*Fr(1,4),1+14*Fr(1,4))==Fr(1,9) and Fr(1,9)>s11
z_lo,z_hi=s11,Fr(23,100)
zs_ok=all(z_lo<=z<=z_hi for z in [1-7*Fr(1,8),1-7*s11,(1-3*Fr(1,8))/5,(1-3*s11)/5,Fr(1,8),s11])
c_ok=8*(1/z_lo-1/z_hi)<38
envelope=all(abs(7*comb(8,0)/(1-7*Fr(2*r_,1+14*r_))**2-comb(8,2)*r_**2/Fr(2*r_,1+14*r_)**2)==0 for r_ in (Fr(1,4),Fr(3,10),Fr(1,3)))
print("uniqueness on [1/5, 1/4]: D(0.11) < 0 throughout (convex quadratic in u, negative at u =",[str(u) for u in u_ends],"):",a_ok,
      "| c >= 1/9 > 0.11:",b_ok,"| all z_j in [0.11, 0.23]:",zs_ok,"| 8(1/0.11 - 1/0.23) < 38:",c_ok,
      "| c is the stationary point of T0/(1-7b) + T2/b (envelope):",envelope)
print("exact bracket: at t = 0.2448655773069, Q <= H(s1) < S:",upper_ok,
      "| at t = 0.2448655773068, s0 < c (branch b = s):",s0<c_lo,"and Q >= H(s0) - |D(s0)| * 5/72 > S:",lower_ok,
      f"(margin {float(Hlo-abs(g)*Fr(5,72)-S_exact(t_lo)):.3e}, |D(s0)| = {float(abs(g)):.1e})")

print("== 9. minimality-from-otherness at sizes 4 and 5: the four-state rule and the absorbing five-state rule (3-studies/otherness/minimality-from-otherness/README.md)")
# Four-state rule: question i exchanges 0 with i and swaps the other two names; answer 1 only at an active name other than i.
# Absorbing rule: a repeated active name goes to E instead of 0; E is absorbing with answers 000.
Qn='XZY'
def four_state(absorbing):
    S=['0','X','Z','Y']+(['E'] if absorbing else []); ans={}; dl={}
    for s in S:
        for i in Qn:
            ans[(s,i)]=int(s not in ('0','E') and s!=i)
            if s=='E': dl[(s,i)]='E'
            elif s=='0': dl[(s,i)]=i
            elif s==i: dl[(s,i)]='E' if absorbing else '0'
            else: dl[(s,i)]=next(x for x in Qn if x not in (s,i))
    return S,ans,dl
def changes_of(ans,dl,word,s='0'):
    a=[]
    for q in word: a.append(ans[(s,q)]); s=dl[(s,q)]
    return [a[k]^a[k+1] for k in range(len(a)-1)]
def end_state(dl,word,s='0'):
    for q in word: s=dl[(s,q)]
    return s
def nine_ok(ans,dl): return all(changes_of(ans,dl,i+i)==[0] for i in Qn) and all(changes_of(ans,dl,i+j+k+i)==[1,1,0] for i,j,k in itertools.permutations(Qn))
obs9=[((),i,i,0) for i in Qn]
for i,j,k in itertools.permutations(Qn): obs9+=[((),i,j,1),((i,),j,k,1),((i,j),k,i,0)]
def merge_conflicts(S,dl,a,b):
    par={s:s for s in S}
    def f(x):
        while par[x]!=x: x=par[x]
        return x
    todo=[(a,b)]
    while todo:
        x,y=todo.pop(); fx,fy=f(x),f(y)
        if fx==fy: continue
        par[fx]=fy; todo+=[(dl[(x,q)],dl[(y,q)]) for q in Qn]
    seen={}
    for h,i,j,bit in obs9:
        key=(f(end_state(dl,h)),i,j)
        if key in seen and seen[key]!=bit: return True
        seen[key]=bit
    return False
for name,absorbing in (("four-state rule",False),("absorbing five-state rule",True)):
    S,ans,dl=four_state(absorbing)
    reach={'0'}; fr=['0']
    while fr:
        s=fr.pop()
        for q in Qn:
            t=dl[(s,q)]
            if t not in reach: reach.add(t); fr.append(t)
    cls={s:tuple(ans[(s,i)]^ans[(dl[(s,i)],j)] for i in Qn for j in Qn) for s in S}
    while True:
        new={s:(cls[s],tuple(cls[dl[(s,q)]] for q in Qn)) for s in S}
        if len(set(new.values()))==len(set(cls.values())): break
        cls=new
    nomerge=all(merge_conflicts(S,dl,a,b) for a,b in itertools.combinations(S,2))
    print(f"{name}: {len(S)} states | fits the nine trials: {nine_ok(ans,dl)} | repeats immediately: {all(ans[(s,q)]==ans[(dl[(s,q)],q)] for s in S for q in Qn)}"
          f" | all reachable: {reach==set(S)} | all futures different: {len(set(cls.values()))==len(S)} | no pair can be merged: {nomerge}")
S4,a4,d4=four_state(False); S5,a5,d5=four_state(True)
print("four-state rule: epsilon ~ XX:",end_state(d4,'XX')==end_state(d4,''),"and XXX ~ X:",end_state(d4,'XXX')==end_state(d4,'X'),
      "| absorbing rule: XX ~ XXX:",end_state(d5,'XX')==end_state(d5,'XXX'),
      "| combining them identifies epsilon with X, and that merger conflicts in the four-state rule:",merge_conflicts(S4,d4,'0','X'))
# D(epsilon, X) in every instrument: equating epsilon with X and appending any w equates w with Xw, so a history equals
# itself with its leading X's removed. A conflict is one class with opposite observed bits on the same ordered pair.
def strip_X(h):
    h=list(h)
    while h and h[0]=='X': h.pop(0)
    return tuple(h)
seen={}; conflict=None
for h,i,j,bit in obs9:
    key=(strip_X(h),i,j)
    if key in seen and seen[key][0]!=bit: conflict=(seen[key][1],h,i,j)
    seen.setdefault(key,(bit,h))
print("D(epsilon, X) for every instrument fitting the nine trials (history-level closure):",conflict is not None,
      "| conflicting observations:",conflict)
