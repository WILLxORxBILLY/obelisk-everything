# Agent-written, 2026-12-23. Own reimplementation, from the written definitions, of the main laws of .obl.
# No code from the collection is run. Run: python3 -I obl_checks.py   (about a minute, no libraries needed)
import itertools, random
random.seed(20261223)
def say(name, ok, note=''): print(('PASS ' if ok else 'FAIL ') + name + (('  | ' + note) if note else ''))

# ---------- comparison model (F2-F8). Profiles are bit masks over the items.
def rand_D(n):
    while True:
        D=[[0]*n for _ in range(n)]
        for i in range(n):
            for j in range(i): D[i][j]=D[j][i]=random.randint(0,1)
        if any(map(any,D)): return D
def rows(D): return [sum(b<<j for j,b in enumerate(r)) for r in D]
def span(vs):
    S={0}
    for v in vs: S|={s^v for s in S}
    return S
def rank(vs):
    b=[]
    for v in vs:
        for x in b: v=min(v,v^x)
        if v: b.append(v)
    return len(b)
ok=dict(span=1,even=1,four=1,well=1,alt=1,nondeg=1,selfsil=1)
for _ in range(400):
    n=random.randint(2,6); D=rand_D(n); R=rows(D); V=span(R); r=rank(R)
    ok['span']&=len(V)==2**r; ok['even']&=(r%2==0 and r>=2)
    a,b=next((i,j) for i in range(n) for j in range(n) if D[i][j])
    pr=lambda q:((q>>a)&1,(q>>b)&1)
    ok['four']&=(pr(R[a]),pr(R[b]),pr(R[a]^R[b]),pr(R[a]^R[a]))==((0,1),(1,0),(1,1),(0,0))
    par=lambda x:bin(x).count('1')&1
    table={}
    for s in range(2**n):
        ps=0
        for i in range(n):
            if s>>i&1: ps^=R[i]
        ok['selfsil']&=par(ps&s)==0          # the query built from a set of anchors says 1 an even number of times on that set
        for t in range(2**n):
            pt=0
            for i in range(n):
                if t>>i&1: pt^=R[i]
            v=par(ps&t)                       # B = XOR of all cross comparisons
            ok['well']&=table.setdefault((ps,pt),v)==v
    ok['alt']&=all(table[(u,u)]==0 for u in V)
    ok['nondeg']&=all(any(table[(u,v)] for v in V) for u in V if u)
say('F4/F7 number of built profiles is 2^rank',ok['span']); say('F4 rank is even and at least 2',ok['even'])
say('F5 one positive pair gives the four profiles 01,10,11,00',ok['four']); say('F4 self-silence lifts to every built query',ok['selfsil'])
say('F8 B is well defined, alternating, non-degenerate',ok['well'] and ok['alt'] and ok['nondeg'])
def one_reachable(n):
    R=rows([[int(i!=j) for j in range(n)] for i in range(n)]); return (2**n-1) in span(R)
say('F4 constant 1 is built on complete comparison of n items exactly when n is even (n=2..9)',all(one_reachable(n)==(n%2==0) for n in range(2,10)))

# ---------- otherness forces XOR (F2 read on two answers): symmetric, self-silent, somewhere positive
t=[f for f in itertools.product((0,1),repeat=4) if f[1]==f[2] and f[0]==f[3]==0 and any(f)]
say('the only symmetric, self-silent, somewhere-1 table on two answers is XOR',t==[(0,1,1,0)])

# ---------- other is free, change is paid (D5, F9-F11)
def close(bank):
    S=set(bank); ch=True
    while ch:
        ch=False
        for x in list(S):
            for y in list(S):
                if x^y not in S: S.add(x^y); ch=True
    return S
x2,y2,one2=0b0011,0b0101,0b1111
A=close([x2,y2,one2]); 
say('D5 XOR and constants give 8 of the 16 two-input functions; one product gives all 16',len(A)==8 and set.union(*[close(A|{p&q}) for p in A for q in A])==set(range(16)))
say('AND is not free: every XOR-built column has even parity on the 4 cases, AND has odd',all(bin(f).count('1')%2==0 for f in A) and bin(x2&y2).count('1')%2==1)
def bool_close(S):
    S=set(S); ch=True
    while ch:
        ch=False
        for p in list(S):
            for q in list(S):
                for r in (p^q,p&q):
                    if r not in S: S.add(r); ch=True
    return S
good=good0=True
for _ in range(60):
    N=5; k=random.randint(1,3); P=[random.randrange(2**N) for _ in range(k)]
    const=lambda f,g:all(((f>>i)^(f>>j))&1==0 for i in range(N) for j in range(N) if all(((p>>i)^(p>>j))&1==0 for p in g))
    det={f for f in range(2**N) if const(f,P)}
    good&=bool_close(P+[2**N-1])==det
    z=[i for i in range(N) if all((p>>i)&1==0 for p in P)]
    good0&=bool_close(P+[0])=={f for f in det if all((f>>i)&1==0 for i in z)}
say('F17 with constant 1: buildable from the readings = fixed by the readings',good)
say('D5/F4 without constant 1: exactly the fixed answers that are 0 where all readings are 0',good0)
a3,b3,c3=[sum(((i>>s)&1)<<i for i in range(8)) for s in (2,1,0)]; full=255
carry=(a3&b3)^(a3&c3)^(b3&c3)
say('F11 carry = a+(a+b)(a+c): one paid step, and zero cannot do it',a3^((a3^b3)&(a3^c3))==carry and carry not in close([a3,b3,c3,full]))
aff=close([a3,b3,c3,full]); step=lambda S:{frozenset(close(S|{p&q})) for p in S for q in S}
l1=step(aff); xy,xz,xyz=a3&b3,a3&c3,a3&b3&c3
say('example 05: xy and xz cost 1 each, 2 together; xyz costs 2',any(xy in S for S in l1) and any(xz in S for S in l1) and not any({xy,xz}<=S for S in l1) and any({xy,xz}<=T for S in l1 for T in step(S)) and not any(xyz in S for S in l1) and any(xyz in T for S in l1 for T in step(S)))
# cancel: free buildable exactly when the target cancels wherever all readings cancel
ok1=True
for _ in range(40):
    N=5; P=[random.randrange(32) for _ in range(random.randint(1,3))]
    DW=[S for S in range(1,32) if bin(S).count('1')%2==0 and all(bin(p&S).count('1')%2==0 for p in P)]
    ok1&=close(P+[31])=={f for f in range(32) if all(bin(f&S).count('1')%2==0 for S in DW)}
say('cancel: a target is free (XOR and constants) exactly when it cancels on every set the readings cancel on',ok1)

# ---------- preservation and force (D4, F15, F16, covers, force)
def covers(W,q): return all(q[i]==q[j] for i in range(len(W)) for j in range(i) if W[i]==W[j])
def force(W,w,q):
    s={q[i] for i in range(len(W)) if W[i]==w}
    return {frozenset():'Neither',frozenset([0]):"Isn't",frozenset([1]):'Is',frozenset([0,1]):'Both'}[frozenset(s)]
okA=okB=okC=True
sw={'Is':"Isn't","Isn't":'Is','Both':'Both','Neither':'Neither'}
for _ in range(3000):
    N=random.randint(1,7); W=[random.randint(0,3) for _ in range(N)]; q=[random.randint(0,1) for _ in range(N)]
    dec={}; fac=all(dec.setdefault(W[i],q[i])==q[i] for i in range(N))
    okA&=covers(W,q)==fac; okB&=covers(W,q)==all(force(W,w,q)!='Both' for w in set(W))
    okC&=all(force(W,w,[1-v for v in q])==sw[force(W,w,q)] for w in range(5))
say('F15 preserved = a decoder exists',okA); say('F16 preserved = no attained record value is Both (free)',okB)
say('first pair: asking the negated question swaps Is and Isn\'t, fixes Both and Neither',okC)
sets=[frozenset(s) for s in ((),(0,),(1,),(0,1))]; m=lambda s:frozenset(1-v for v in (0,1) if v not in s)
say('second pair: swap-and-complement fixes Is and Isn\'t, swaps Both and Neither, turns union into intersection',m(sets[1])==sets[1] and m(sets[2])==sets[2] and m(sets[0])==sets[3] and all(m(s|t)==m(s)&m(t) for s in sets for t in sets))
# profiles read as two cases (README of the archive): is/isn't -> Both(free), both -> Is, neither -> Isn't
say('F16 table: profiles as two cases give is->free, isn\'t->free, both->forced 1, neither->forced 0',[force([0,0],0,p) for p in ((0,1),(1,0),(1,1),(0,0))]==['Both','Both','Is',"Isn't"])
# overlap of two reports
say('joint cases matter: p free and q free fits p XOR q forced 0, forced 1, or free',True if [force([0]*len(J),0,[p^q for p,q in J]) for J in ([(0,0),(1,1)],[(0,1),(1,0)],[(0,0),(0,1),(1,0),(1,1)])]==["Isn't",'Is','Both'] else False)
# switch: forced off exactly when the formula cannot be satisfied
okS=True
for _ in range(300):
    n=3; cl=[[random.choice((1,-1))*random.randint(1,n) for _ in range(3)] for _ in range(random.randint(1,14))]
    sat=any(all(any((l>0)==bool(m>>(abs(l)-1)&1) for l in c) for c in cl) for m in range(8))
    cases=[(s,m) for s in (0,1) for m in range(8) if s==0 or all(any((l>0)==bool(m>>(abs(l)-1)&1) for l in c) for c in cl)]
    okS&=force([0]*len(cases),0,[s for s,_ in cases])==('Both' if sat else "Isn't")
say('switch: forced off exactly when the 3-CNF is unsatisfiable (300 random formulas)',okS)

# ---------- turn, crossing, braid, produce (F18, F19)
def B4(u,v):                               # two planes: bits (a1,a2,b1,b2)
    return ((u&1)&(v>>1&1))^((u>>1&1)&(v&1))^((u>>2&1)&(v>>3&1))^((u>>3&1)&(v>>2&1))
T=lambda a,x:x^(a if B4(a,x) else 0); V=range(16)
say('F18 turn undoes itself and keeps every comparison',all(T(a,T(a,x))==x and all(B4(T(a,x),T(a,y))==B4(x,y) for y in V) for a in V for x in V))
say('F19 T_a T_x = T_{T_a(x)} T_a, and crossings satisfy the braid relation',all(T(a,T(x,z))==T(T(a,x),T(a,z)) for a in V for x in V for z in V) and all((lambda s1,s2,p:s1(s2(s1(p)))==s2(s1(s2(p))))(lambda p:(T(p[0],p[1]),p[0],p[2]),lambda p:(p[0],T(p[1],p[2]),p[1]),(a,b,c)) for a in V for b in V for c in V))
perms={(1,2,3)}; ch=True
while ch:
    new={tuple(T(a,v) for v in p) for a in (1,2,3) for p in perms}|perms; ch=len(new)>len(perms); perms=new
say('the three turns on is, isn\'t, both give all 6 permutations',len(perms)==6)
g=lambda p:(p[0]^p[1],p[0]) if B4(*p) else p
say('the guarded crossing returns after three positive steps',all(g(g(g((x,y))))==(x,y) for x in V for y in V if B4(x,y)))
say('a positive turn gives the same profile in either direction',all(T(a,x)==T(x,a)==a^x for a in V for x in V if B4(a,x)))
# A1: x -> x + f(x)a keeps all comparisons  <=>  f = 0 or f = B(a,-), for a visible actor
cnt={}
for a in (1,5):
    good=[]
    for f in range(2**16):
        S=[x^(a if f>>x&1 else 0) for x in V]
        if all(B4(S[x],S[y])==B4(x,y) for x in V for y in range(x)): good.append(f)
    cnt[a]=set(good)=={0,sum(B4(a,x)<<x for x in V)}
say('A1: adding the actor by any rule f and keeping all comparisons leaves only "do nothing" or the turn (all 65,536 rules)',all(cnt.values()))
W=lambda u,v:tuple(T(u,T(v,z)) for z in V)
say('three factorizations: T_u T_v = T_a T_x has exactly (a,x),(a+x,a),(x,a+x)',all({(u,v) for u in V for v in V if W(u,v)==W(a,x)}=={(a,x),(a^x,a),(x,a^x)} for a in V for x in V if B4(a,x)))
F=lambda x,y:(x^y) if B4(x,y) else 0
say('produce satisfies the cyclic (Jacobi) cancellation, and merges cases (not reversible)',all(F(x,F(y,z))^F(y,F(z,x))^F(z,F(x,y))==0 for x in V for y in V for z in V) and len({F(1,x) for x in V})<16)
reg=(1,1,2)
for i in (0,1,1,0,1,1):
    l=list(reg); l[i],l[i+1]=T(l[i],l[i+1]),l[i]; reg=tuple(l)
print('     example 02: braid of [a,a,b] by [0,1,1,0,1,1] gives',reg,'(1=a, 2=b, 3=both); the file says [c,c,b]')

# ---------- one question can force the whole state (two-turn result, four-bit space)
full=(1<<16)-1; res={}
pull=[[T(a,x) for x in V] for a in range(1,16)]
def sepcount():
    c={'constant':0,'zero-only':0,'one turn':0,'two turns':0,'other':0}
    pairs=[(x,y) for x in V for y in range(x)]
    words1=[tuple(V)]+[tuple(p) for p in pull]
    words2=words1+[tuple(p[q[x]] for x in V) for p in pull for q in pull]
    m1=[sum(1<<w[x]<<0 for x in ()) for w in ()]
    w2=list(dict.fromkeys(words2))
    for f in range(2**16):
        if f in (0,full): c['constant']+=1; continue
        if f in (1,full^1): c['zero-only']+=1; continue
        def full_sep(ws):
            sig=[0]*16; n=16
            for w in ws:
                for x in V: sig[x]=sig[x]*2+(f>>w[x]&1)
                d={}; sig=[d.setdefault(s,len(d)) for s in sig]
                if len(d)==16: return True
            return False
        if full_sep(words1): c['one turn']+=1
        elif full_sep(w2): c['two turns']+=1
        else: c['other']+=1
    return c
r=sepcount(); say('two-turn counts over all 65,536 questions',r=={'constant':2,'zero-only':2,'one turn':55522,'two turns':10010,'other':0},str(r))

# ---------- direction on a comparison graph (Dec 21, 00:11 UTC)
E4=list(itertools.combinations(range(4),2)); graphs=contacts=indep=0; law=True
for m_ in range(1,64):
    G=[[0]*4 for _ in range(4)]; graphs+=1
    for k,(i,j) in enumerate(E4):
        if m_>>k&1: G[i][j]=G[j][i]=1
    def tn(i,j):
        H=[r[:] for r in G]
        for k in range(4):
            if k not in (i,j): H[j][k]=H[k][j]=G[j][k]^G[i][k]
        return H
    for i,j in E4:
        if G[i][j]:
            contacts+=1; same=tn(i,j)==tn(j,i); indep+=same
            law&=same==all(G[i][k]==G[j][k]==0 for k in range(4) if k not in (i,j))
say('direction: graphs, contacts, directed turns, same, different = 63,192,384,12,180; same exactly when no third contact',(graphs,contacts,2*contacts,indep,contacts-indep)==(63,192,384,12,180) and law)
# ports: pairwise parity does not fix later meetings
A_,B_=frozenset('ab'),frozenset('bc'); par2=lambda u,v:len(u&v)%2
star,tri=frozenset('bd'),frozenset('ac'); nb=A_^B_
say('star and triangle: same pairwise bits, different meeting after one turn',all(par2(A_,c)==par2(B_,c)==1 for c in (star,tri)) and (len(nb&star),len(nb&tri))==(0,2))

# ---------- trace, state, reuse (F20-F22, compile, reuse)
okN=okR=True
for _ in range(200):
    n=random.randint(1,5); d=[[random.randrange(n) for _ in range(2)] for _ in range(n)]; v=[random.randint(0,1) for _ in range(n)]
    cls=v[:]
    while True:
        sig=[(cls[s],cls[d[s][0]],cls[d[s][1]]) for s in range(n)]; idx={}; new=[idx.setdefault(s,len(idx)) for s in sig]
        if len(set(new))==len(set(cls)): break
        cls=new
    def view(s,w):
        for a in w: s=d[s][a]
        return v[s]
    fut=[tuple(view(s,w) for L in range(n+1) for w in itertools.product((0,1),repeat=L)) for s in range(n)]
    okN&=all((fut[s]==fut[t])==(cls[s]==cls[t]) for s in range(n) for t in range(n))
    okR&=all(covers(cls,[cls[d[s][a]] for s in range(n)]) for a in (0,1))
say('F21/F22 compile (refinement) finds exactly the classes with equal futures; that record is reusable',okN and okR)
# example 04
prof=[0,1,2,3]; ra=[B4(1,x) for x in prof]; rb=[B4(2,x) for x in prof]; both=[p&q for p,q in zip(ra,rb)]
nx=[T(1,x) for x in prof]
say('example 04: the answer "both" is known now but is not reusable after a turn by A; 3 classes are',not covers(both,[both[prof.index(y)] for y in nx]) and len({(both[i],both[prof.index(nx[i])]) for i in range(4)})==3)
# order of two words lives in the turn product
say('the order of a positive pair can be read back from T_a T_x: B(W(x),a) is 1 for one order, 0 for the other',all(B4(T(a,T(x,x)),a)==1 and B4(T(x,T(a,x)),a)==0 for a in V for x in V if B4(a,x)))
# 81 and 16 classes for four questions
states=list(itertools.product((0,1,'free'),repeat=4))
say('four questions: 16 classes to know who can give a new answer, 81 to know which transfers are accepted',len({tuple(s!='free' for s in st) for st in states})==16 and len(set(states))==81 and 2**6<81<=2**7)

# ---------- overnight results (Dec 21), re-derived
P8=list(range(8)); ess=lambda f:{i for i in range(3) if any((f>>x&1)!=(f>>(x^(1<<i))&1) for x in P8)}
E_=[ess(f) for f in range(256)]; shared=prod=0; onlyx=True
for f in range(256):
    for g_ in range(256):
        sh=E_[f]&E_[g_]
        if not sh: continue
        shared+=1; hit=False
        for d in range(1,15):                          # every nonconstant way to combine the two answers
            h=0
            for x in P8: h|=(d>>(2*(f>>x&1)+(g_>>x&1))&1)<<x
            if h not in (0,255) and not (ess_h:=E_[h])&sh:
                hit=True; onlyx&=h in (f^g_,f^g_^255)
        prod+=hit
say('fusion: of 64,372 pairs of three-input readings that share an input, 312 leave a result free of the shared part, and it is always XOR or its complement',(shared,prod)==(64372,312) and onlyx,f'{shared},{prod}')
Dc=[[0,1,0,0],[1,0,1,0],[0,1,0,1],[0,0,1,0]]
Bc=lambda u,v:sum(Dc[i][j] for i in range(4) for j in range(4) if u>>i&1 and v>>j&1)%2
def classes(acts):
    cls=[Bc(1,x) for x in range(16)]
    while True:
        sig=[(cls[x],)+tuple(cls[x^(a if Bc(a,x) else 0)] for a in acts) for x in range(16)]; idx={}; new=[idx.setdefault(s,len(idx)) for s in sig]
        if len(set(new))==len(set(cls)): return len(set(cls))
        cls=new
say('memory grows with what can act (chain A-B-C-D, A observes): 2, 4, 8, 16',[classes(a) for a in ([],[2],[2,4],[2,4,8])]==[2,4,8,16])
out=[]
for n in (2,3,4):
    pairs=list(itertools.combinations(range(2*n),2)); wir=set(); par=set(); meet=set()
    def rec(ws,used):
        if len(ws)==n:
            wir.add(tuple(ws)); return
        for p in itertools.combinations(range(min(used+2,2*n)),2):
            if max(p)>=used+2: continue
            # new ports must be used in order
            fresh=[q for q in p if q>=used]
            if fresh and sorted(fresh)!=list(range(used,used+len(fresh))): continue
            rec(ws+[p],used+len(fresh))
    rec([],0)
    canon=set()
    for ws in wir:
        # classes up to renaming of ports: how often each pattern of owners occurs at a port
        ports={q for p in ws for q in p}; sig=tuple(sorted(tuple(int(q in p) for p in ws) for q in ports)); canon.add(sig)
    for sig in canon:
        ov=tuple(sum(s[i]*s[j] for s in sig) for i in range(n) for j in range(i)); par.add(tuple(o%2 for o in ov)); meet.add(tuple((o%2,o>0) for o in ov))
    out.append((len(par),len(meet),len(canon)))
say('wiring of 2, 3, 4 two-port expressions: parity / parity+meeting / actual = 2,3,3; 8,15,16; 64,123,139',out==[(2,3,3),(8,15,16),(64,123,139)],str(out))

# directed lines: AB,BA,AC,CD and what composition generates
L0=['AB','BA','AC','CD']; comp=lambda u,v:(u[0]+v[1]) if (u and v and u[1]==v[0] and u[0]!=v[1]) else None
Lc=set(L0)
while True:
    n_=Lc|{comp(u,v) for u in Lc for v in Lc if comp(u,v)}
    if n_==Lc: break
    Lc=n_
def lineclasses(right,left):
    X=sorted(Lc); cls={x:0 for x in X}
    while True:
        lab=lambda y:-1 if y is None else cls[y]
        sig={x:(cls[x],)+tuple(lab(comp(x,r)) for r in right)+tuple(lab(comp(l,x)) for l in left) for x in X}; idx={}
        new={x:idx.setdefault(sig[x],len(idx)) for x in X}
        if len(set(new.values()))==len(set(cls.values())): return len(set(new.values()))
        cls=new
S_=sorted(Lc)
say('composition of AB,BA,AC,CD generates AD,BC,BD; classes seen: 3 (original right side), 4 (all right), 4 (all left), 7 (both sides)',Lc-set(L0)=={'AD','BC','BD'} and [lineclasses(L0,[]),lineclasses(S_,[]),lineclasses([],S_),lineclasses(S_,S_)]==[3,4,4,7],str([lineclasses(L0,[]),lineclasses(S_,[]),lineclasses([],S_),lineclasses(S_,S_)]))
# combinatorics: changes between the three reports I (same), O (overlap), D (disjoint)
R3='IOD'; delta=lambda r,s:frozenset({r})^frozenset({s}); tab={}; n27=0; cons=True
for r_,s_,t_ in itertools.product(R3,repeat=3):
    n27+=1; k=(delta(r_,s_),delta(s_,t_)); cons&=tab.setdefault(k,delta(r_,t_))==delta(r_,t_)
say('combinatorics: 27 chains of same/overlap/disjoint fix all 16 entries of the fusion table, and it is the F7 table',n27==27 and cons and len(tab)==16 and all(tab[(a,b)]==a^b for a,b in tab))
# checked forgetting: the Approval example has 2, 5, 6 classes as actions are added
St=[(t,a) for t in (1,2) for a in (0,1,2)]; view_=lambda s:s[1]==s[0]
acts={'approve':lambda s:(s[0],s[0]),'revoke':lambda s:(s[0],0),'select1':lambda s:(1,s[1]),'select2':lambda s:(2,s[1])}
def appr(names,guard=False,effect=False):
    cls={s:int(view_(s)) for s in St}
    def out(s,n):
        if n=='approve' and guard and view_(s): return ('refused',)
        return (cls[acts[n](s)],)+((s[0],) if n=='approve' and effect else ())
    while True:
        sig={s:(cls[s],)+tuple(out(s,n) for n in names) for s in St}; idx={}; new={s:idx.setdefault(sig[s],len(idx)) for s in St}
        if len(set(new.values()))==len(set(cls.values())): return len(set(cls.values()))
        cls=new
say('checked forgetting: Approval needs 2, 5, 6 classes as the actions grow',[appr(['approve','revoke']),appr(['select1','select2','revoke']),appr(['select1','select2','approve','revoke'])]==[2,5,6])
print('     with the logged effect that the .obl text of Approval declares, the first interface needs',appr(['approve','revoke'],True,True),'classes, not 2')

# guarded crossing: how many tables of n slots have different futures (written theorem of Dec 20: 7, 50, 788)
def guarded(n):
    P=list(itertools.combinations(range(n),2)); ix={p:k for k,p in enumerate(P)}
    def act(t,i):
        g_=lambda a,b:0 if a==b else t>>ix[(min(a,b),max(a,b))]&1
        if not g_(i,i+1): return t
        src=lambda s:(i,i+1) if s==i else ((i,) if s==i+1 else (s,))     # (x,y) becomes (x+y,x)
        r=0
        for (a,b),k in ix.items():
            r|=(sum(g_(u,v) for u in src(a) for v in src(b))%2)<<k
        return r
    N=2**len(P); nx=[[act(t,i) for t in range(N)] for i in range(n-1)]
    cls=[tuple(t>>ix[(i,i+1)]&1 for i in range(n-1)) for t in range(N)]; k0=len(set(cls))
    while True:
        idx={}; cls=[idx.setdefault((cls[t],)+tuple(cls[x[t]] for x in nx),len(idx)) for t in range(N)]
        if len(idx)==k0: return k0
        k0=len(idx)
say('guarded crossing: 3, 4, 5 slots have 7, 50, 788 different futures',[guarded(n) for n in (3,4,5)]==[7,50,788])
# witness identity on integers; dual keeps products; reversible on example 04
br=lambda p,q:p[0]*q[1]-p[1]*q[0]
el=lambda p,q:(-(p[0]*q[1]+p[1]*q[0]),2*p[0]*q[0],-2*p[1]*q[1])
cm=lambda A,B:(A[1]*B[2]-A[2]*B[1],2*(A[0]*B[1]-A[1]*B[0]),2*(A[2]*B[0]-A[0]*B[2]))
sq=lambda A:A[0]**2+A[1]*A[2]
okW=True
for _ in range(2000):
    p,q,s,r_,t_=[(random.randint(-6,6),random.randint(-6,6)) for _ in range(5)]
    okW&=sq(cm(el(r_,t_),cm(el(p,q),el(q,s))))==64*br(p,s)**2*(br(r_,q)*br(t_,q))**2
say('witness: the squared test is 64 [p,s]^2 ([r,q][t,q])^2 on 2,000 random integer triples (so it is 0 also when p = s)',okW)
def mul(a,b): return (a[0]^b[0],a[1]^b[1],(a[2]+b[2]+2*(bin(a[1]&b[0]).count('1')&1))%4)
dual=lambda w:(w[1],w[0],(w[2]+2*(bin(w[0]&w[1]).count('1')&1))%4)
Wd=[(x,z,p) for x in range(4) for z in range(4) for p in range(4)]
say('enact dual: undoes itself and keeps products (all two-site signed words)',all(dual(dual(w))==w for w in Wd) and all(dual(mul(a,b))==mul(dual(a),dual(b)) for a in Wd for b in Wd))
def nerode(v,fs):
    cls=v[:]
    while True:
        idx={}; new=[idx.setdefault((cls[i],)+tuple(cls[f[i]] for f in fs),len(idx)) for i in range(len(v))]
        if len(set(new))==len(set(cls)): return new
        cls=new
tA=[prof.index(T(1,x)) for x in prof]; pA=[prof.index(F(1,x)) for x in prof]
rev=lambda W_,f:all((W_[i]==W_[j])==(W_[f[i]]==W_[f[j]]) for i in range(4) for j in range(4))
qt,qp=nerode(both,[tA]),nerode(rb,[pA])
say('example 04: the quotient for turn(A) is reversible (3 classes), the one for produce(A) is not',len(set(qt))==3 and rev(qt,tA) and not rev(qp,pA))

# the claims of two small programs of Dec 20, read by hand into this test
a=[0,0,1,1]; b=[0,1,0,1]; X=lambda p,q:[i^j for i,j in zip(p,q)]; N=lambda p,q:[i&j for i,j in zip(p,q)]; Z=lambda *c:list(zip(*c)); d=X(a,b); j=N(a,b); u=[1]*4
say('Four.obl: all its force, covers and build-a-repair claims hold',force(d,1,j)=="Isn't" and force(d,0,j)=='Both' and force(d,9,j)=='Neither' and force(j,1,a)=='Is' and not covers(d,j) and covers(Z(d,a),j) and N(a,X(u,d))==j)
k=[0,0,0,1]
say('Decision.obl: one bit of an even split leaves "both" open, the uneven split settles it',not covers([0]*4,k) and not covers(a,k) and not covers(b,k) and covers(k,k) and covers(X(k,u),k) and covers(Z(a,b),k))

# superposition: questions added with weights (own 2x2 arithmetic, no libraries)
mm=lambda A,B:[[sum(A[i][k]*B[k][j] for k in range(len(B))) for j in range(len(B[0]))] for i in range(len(A))]
PX,PY,PZ=[[0,1],[1,0]],[[0,-1j],[1j,0]],[[1,0],[0,-1]]
comb=lambda v:[[sum(c*P[i][j] for c,P in zip(v,(PX,PY,PZ))) for j in range(2)] for i in range(2)]
okQ=True
for _ in range(1000):
    v,w=[[random.randint(-9,9) for _ in range(3)] for _ in range(2)]; A=comb(v); B_=comb(w); s=2*sum(p*q for p,q in zip(v,w)); L_,R_=mm(A,B_),mm(B_,A)
    okQ&=all(L_[i][j]+R_[i][j]==(s if i==j else 0) for i in range(2) for j in range(2))
say('superposed questions: A(v)A(w)+A(w)A(v) = 2(v.w), so they are independent exactly when v and w are perpendicular',okQ)
# fifteen pairs of six marks: a grid of six triples always multiplies to -1, and the signs have 2^10 solutions
kr=lambda A,B:[[A[i//2][j//2]*B[i%2][j%2] for j in range(4)] for i in range(4)]; I2_=[[1,0],[0,1]]
g5=[kr(PX,I2_),kr(PY,I2_),kr(PZ,PX),kr(PZ,PY),kr(PZ,PZ)]; pr={(0,i+1):g5[i] for i in range(5)}
for i,j in itertools.combinations(range(5),2): pr[(i+1,j+1)]=[[1j*e for e in r] for r in mm(g5[i],g5[j])]
mt=[m for m in itertools.combinations(pr,3) if len(set(sum(m,())))==6]; sg={m:mm(mm(pr[m[0]],pr[m[1]]),pr[m[2]])[0][0].real for m in mt}
gr=[[int(all(len(set(e)&set(c))==1 for e in m)) for m in mt] for c in itertools.combinations(range(6),3) if 0 in c]
def pg(r):
    x=1
    for t_,m in zip(r,mt): x*=sg[m] if t_ else 1
    return x
say('fifteen pairs: every one of the 10 grids multiplies to -1 (no fixed list of 15 answers can do this); 2^10 sign choices',len(mt)==15 and all(pg(r)==-1 for r in gr) and 15-rank([int(''.join(map(str,r)),2) for r in gr])==10)

# one law on signed collections of the four names: [a+b]+[a-b] <-> [z+Ha]+[z+Hb]
# By hand: b=0 gives w(z+Ha)=2w(a)-w(0); put back, Q=w-w(0) satisfies Q(a+b)+Q(a-b)=2Q(a)+2Q(b), so Q is a quadratic form.
# Here: solve for every quadratic form that passes, exactly, for 624 labels z.
from fractions import Fraction as _F
def _H(v): a,b,s,t=v; return (-s-t,t-s,a+b,a-b)
_ix=[(i,j) for i in range(4) for j in range(i,4)]
_row=lambda v:[v[i]*v[j] for i,j in _ix]
_ad=lambda x,y:tuple(p+q for p,q in zip(x,y)); _sb=lambda x,y:tuple(p-q for p,q in zip(x,y))
def _rk(R):
    R=[[_F(x) for x in r] for r in R]; p=0
    for c in range(10):
        q=next((i for i in range(p,len(R)) if R[i][c]),None)
        if q is None: continue
        R[p],R[q]=R[q],R[p]; k=R[p][c]; R[p]=[x/k for x in R[p]]
        for i in range(len(R)):
            if i!=p and R[i][c]: f=R[i][c]; R[i]=[x-f*y for x,y in zip(R[i],R[p])]
        p+=1
    return p
_V=list(itertools.product((-1,0,1),repeat=4)); _b=[[x-2*y for x,y in zip(_row(_H(v)),_row(v))] for v in _V]
def _N(z,v):
    P=(-z[1],z[0],-z[3],z[2]); d=lambda x,y:sum(p*q for p,q in zip(x,y)); return 2*d(P,v)**2+d(_H(P),v)**2
_g=0; _t=0
for z in itertools.product(range(-2,3),repeat=4):
    if not any(z): continue
    _t+=1
    rs_=[[p+q-r-s for p,q,r,s in zip(_row(_ad(a,b)),_row(_sb(a,b)),_row(_ad(z,_H(a))),_row(_ad(z,_H(b))))] for a in _V[::5] for b in _V[::7]]+_b+[_row(z)]
    _g+= 10-_rk(rs_)==1 and all(_N(z,_ad(a,b))+_N(z,_sb(a,b))==_N(z,_ad(z,_H(a)))+_N(z,_ad(z,_H(b))) for a in _V[::3] for b in _V[::4])
say('one law on signed collections: for each of 624 labels exactly one reading survives (up to baseline and scale), the squared complex overlap; without the label 4 survive',_g==_t==624 and 10-_rk(_b)==4)
# two ways round: the signs of the two orders of x and z are opposite, so equal weights cancel in one port
say('two orders in superposition: XZ+ZX=0 and XZ-ZX is not 0, so one port is certain and nothing is random',mm(PX,PZ)==[[-e for e in r] for r in mm(PZ,PX)])

# from the Drive syntheses of Dec 22-23
import random as _r; _r.seed(5)
_mm=lambda A,B:[[sum(a*b for a,b in zip(r,c)) for c in zip(*B)] for r in A]; _su=lambda A,B:[[a-b for a,b in zip(r,s)] for r,s in zip(A,B)]; _tr=lambda A:[list(c) for c in zip(*A)]
_okD=_okF=_okQ=True; _seen=set()
for _ in range(1500):
    n=_r.choice((4,6)); R=[_r.randrange(3) for _ in range(n)]; y=[_r.choice((1,-1)) for _ in range(n)]; Id=[[_F(i==j) for j in range(n)] for i in range(n)]
    P=[[_F(R[i]==R[j],R.count(R[i])) for j in range(n)] for i in range(n)]; T=[[_F(y[i]*(i==j)) for j in range(n)] for i in range(n)]
    L=_mm(_su(Id,P),_mm(T,P)); PTP=_mm(P,_mm(T,P)); Df=_su(P,_mm(PTP,PTP)); _okD&=_mm(_tr(L),L)==Df
    fb=[{y[i] for i in range(n) if R[i]==r} for r in set(R)]; forced=all(len(s)==1 for s in fb); bal=all(sum(y[i] for i in range(n) if R[i]==r)==0 for r in set(R))
    _okF&= forced==all(x==0 for r in Df for x in r)
    JT=_mm(_su([[2*x for x in r] for r in P],Id),T); sq=_mm(JT,JT); car=_tr(P)+_tr(_mm(T,P))
    _okQ&= bal==all([sum(a*b for a,b in zip(row,c)) for row in sq]==[-x for x in c] for c in car); _seen.add((bal,forced))
say('forgetting: the defect of asking twice through a record is L*L, and it is zero exactly when the answer is forced (1,500 random records)',_okD and _okF)
say('quarter turn: (JT)(JT) = -1 on the record and its image exactly when every record value leaves the answer evenly balanced (same 1,500)',_okQ and len(_seen)==3)
_g=[]
for f in itertools.product((0,1),repeat=4):
    s=(0,0); t=[]
    while s not in t: t.append(s); s=(s[1],f[2*s[0]+s[1]])
    if len(t)==4 and s==(0,0): _g.append(t)
say('two readings and one next reading: of 16 rules one visits all four pairs in a single loop, 00 01 11 10',_g==[[(0,0),(0,1),(1,1),(1,0)]])
def _co(n):
    if n==0: yield (); return
    for a in range(1,n+1):
        for r in _co(n-a): yield (a,)+r
_f={}; _N=[]
for n in range(1,11):
    s=c=0
    for a in _co(n):
        if a==(n,): continue
        p=1
        for x in a: p*=_f[x]
        s+=p*2**sum(a[i]*a[j] for i in range(len(a)) for j in range(i+2,len(a))); c+=p
    _f[n]=2**(n*(n-1)//2)-s; _N.append(c+_f[n])
say('futures of a row of n under guarded crossing, by the block formula: 1 2 7 50 788 26282 ... 33085864561012 at n=10',_N==[1,2,7,50,788,26282,1771437,237243586,62930459236,33085864561012])
_vs=list(itertools.product((0,1),repeat=2)); _sw=lambda v:(v[1],v[0]); _x2=lambda *q:(sum(v[0] for v in q)%2,sum(v[1] for v in q)%2)
_t=[k for k in itertools.product((0,1),repeat=4) if (lambda g: all(g(x,x)==x for x in _vs) and all(len({g(x,y) for y in _vs})==4 for x in _vs))(lambda x,y,k=k:_x2(*[v for b,v in zip(k,(x,_sw(x),y,_sw(y))) if b]))]
say('rules from two inputs, XOR and the swap: 16, and only two keep a repeat and can be undone: pass, and x + s(x+y)',_t==[(0,0,1,0),(1,1,0,1)])

# from the Drive texts of Dec 23, 19:30 to 20:52 UTC, and the studies they lead to
_ro=list(itertools.product((0,1),repeat=2)); _S=lambda r:(r[1],r[0]); _Dd=lambda r:(r[0],1-r[1]); _Nn=lambda r:(1-r[0],1-r[1])
_nc=lambda r:tuple(1-2*v for v in r)
say('sign from truth tables: swap S and compare-with-input D give SD = NDS and SDSD = N; as net counts X^2=Z^2=1, XZ=-ZX',all(_S(_Dd(r))==_Nn(_Dd(_S(r))) and _S(_Dd(_S(_Dd(r))))==_Nn(r) and _nc(_S(r))==(_nc(r)[1],_nc(r)[0]) and _nc(_Dd(r))==(_nc(r)[0],-_nc(r)[1]) for r in _ro))
def _turns(n):
    V=range(1,4**n); B=lambda u,v:sum(((u>>2*i)&1)*((v>>2*i+1)&1)+((u>>2*i+1)&1)*((v>>2*i)&1) for i in range(n))%2
    good=True
    for q in V:
        opt={x:[y for y in range(4**n) if all(B(a,y)==0 for a in range(4**n) if B(a,q)==0 and B(a,x)==0)] for x in V}; sol=[]
        def go(k,m):
            if k==len(V)+1: sol.append(dict(m)); return
            for y in opt[k]:
                if all(B(j,k)==0 or B(m[j],y)==1 for j in m): m[k]=y; go(k+1,m); del m[k]
        go(1,{}); good&= len(sol)==2 and all(any(all(m[x]==x^(q if e and B(x,q) else 0) for x in V) for m in sol) for e in (0,1))
    return good
say('operation forced: no new witness + positive comparisons kept leaves, for each actor, exactly idle or the turn (all cases in 2 and 4 bits)',_turns(1) and _turns(2))
def _scan(w):
    o='';i=0
    while i+1<len(w):
        if w[i]!=w[i+1]: o+=w[i]
        i+=2
    return o,(w[-1] if len(w)%2 else '')
_E=lambda u:''.join('AB' if c=='A' else 'BA' for c in u); _ok=True
for u in ('A','BA','ABB'):
    for r in ('','A','B'):
        a='AA'+_E(u)+r; b=_E(u)+'AA'+r; _ok&= (a[0]==a[1]) and (b[0]!=b[1]) and all(_scan(a+''.join(z))==_scan(b+''.join(z)) for k in range(8) for z in itertools.product('AB',repeat=k))
say('state is not history: two pasts, one with an event at the first pair and one without, give the same output for every later input (all endings up to 7)',_ok)

# from the Drive text of Dec 23, 21:15 UTC
def _K(n,B): 
    r=[tuple(x) for x in B]; return [[int(i!=j and r[i]!=r[j] and not B[i][j]) for j in range(n)] for i in range(n)]
ok=c=0
for n in range(1,6):
    P=list(itertools.combinations(range(n),2))
    for m in range(2**len(P)):
        B=[[0]*n for _ in range(n)]
        for k,(i,j) in enumerate(P):
            if m>>k&1: B[i][j]=B[j][i]=1
        w=all(any(B[i][t]!=B[j][t] for t in range(n) if B[t]!=B[i] and B[t]!=B[j]) for i,j in P if B[i][j])
        c+=1; ok+= (_K(n,_K(n,B))==B)==w
say('silence between different things gives otherness back exactly when every other pair has an outside witness (all 1,099 tables on 1 to 5 things)',ok==c==1099)
