"""Growing a world from one witness by disclosing traces (step 59, repeated). Plain Python.
Step 62; see related/From-one-witness.md.
World: independent start items; Gram rows G; charge 1 on each. A disclosure adds a trace t, with the row of a made meaning m, and a
reader W that tells t from every old item with the same meaning: W is other to t and silent to m. W may read anything else as well."""
import random,itertools
pc=lambda x:bin(x).count('1')
class World:
    def __init__(s): s.G=[0b10,0b01]
    def add(s,row):
        k=len(s.G)
        for i in range(k):
            if row>>i&1: s.G[i]|=1<<k
        s.G.append(row)
    def B(s,u,v):
        r=0
        for i,g in enumerate(s.G):
            if u>>i&1: r^=pc(g&v)&1
        return r
    def row(s,m): return sum(s.B(1<<i,m)<<i for i in range(len(s.G)))
    def q(s,u): return (pc(u)+sum(pc(g&u&((1<<i)-1)) for i,g in enumerate(s.G) if u>>i&1))&1
    def reach(s):
        st=[1<<i for i in range(len(s.G))];S=set(st);todo=list(st)
        while todo:
            a=todo.pop()
            for x in list(S):
                if a^x not in S and s.B(a,x): S.add(a^x);todo.append(a^x)
        return S
    def disclose(s,m,extra):
        assert pc(extra&m)%2==0          # W is silent to m
        s.add(s.row(m));k=len(s.G);s.add(1<<(k-1)|(extra&((1<<(k-1))-1)))
    def fresh_pair(s): s.add(0);s.add(1<<(len(s.G)-1))
def look(w):
    N=2**len(w.G);c=[u for u in range(N) if w.q(u)];S=w.reach();assert S<=set(c)
    nondeg=all(w.row(u) for u in range(1,N));return len(S),len(c),N-len(c),nondeg
print('0 disclosures:',look(World()))
# every choice of trace and of reader at one disclosure; then random choices
res=set()
for m in World().reach():
    for extra in range(4):
        if pc(extra&m)%2==0: w=World();w.disclose(m,extra);res.add(look(w))
print('1 disclosure, every choice (6): (made, charged, uncharged with neither, no silent part)',res)
random.seed(2)
def rnd(w):
    m=random.choice(sorted(w.reach()))
    while True:
        e=random.getrandbits(len(w.G))
        if pc(e&m)%2==0: w.disclose(m,e);return
base=[]
for m in World().reach():
    for extra in range(4):
        if pc(extra&m)%2==0: w=World();w.disclose(m,extra);base.append(w)
import copy
res=set();n=0
for w0 in base:
    for m in w0.reach():
        for extra in range(16):
            if pc(extra&m)%2: continue
            w=copy.deepcopy(w0);w.disclose(m,extra);res.add(look(w));n+=1
print(f'2 disclosures, every choice ({n}):',res)
for k,trials in((3,40),(4,4)):
    res=set()
    for _ in range(trials):
        w=World()
        for _ in range(k):
            rnd(w)
        res.add(look(w))
    print(f'{k} disclosures, {trials} random choices:',res)
w=World();w.fresh_pair();print('compare: a second pair put in the start:',look(w))
w=World();w.fresh_pair();w.fresh_pair();print('compare: three pairs put in the start:',look(w))
# keep one made item J. Among the items silent to J, exactly one of m, m+J is charged
for k in(0,1,2,3):
    w=World()
    for _ in range(k): rnd(w)
    S=w.reach();out=set()
    for J in S:
        sil=[u for u in range(2**len(w.G)) if not w.B(u,J)];assert all(w.q(m)!=w.q(m|J) for m in sil)
        made=[m for m in S if not w.B(m,J)]
        classes={min(m,m^J) for m in made if m!=J};full=2**(len(w.G)-2)-1
        trip=any(not w.B(a,b) and ((a^b) in S or (a^b^J) in S) and a not in(b,b^J) for a in made for b in made if a!=J and b!=J)
        out.add((len(made),len(classes),full,trip))
    print(f'keep one item, {k} disclosures: (made and silent to J, different meanings apart from J, all there are, a full silent set)',out)
# 3. the count: charged minus uncharged doubles at each disclosure and never changes sign
c,u=3,1
for k in range(1,9):
    c,u=3*c+u,3*u+c;assert (c,u)==(2**k*(2**(k+1)+1),2**k*(2**(k+1)-1)) and c-u==2**(k+1)
# 4. words as signed meanings: the half of step 26f, with 1 on each start item. Sums of words with whole-number weights.
def alg(w):
    k=len(w.G);low=[w.G[i]&((1<<i)-1)|(1<<i) for i in range(k)]
    def s(u,v):
        r=0
        for i in range(k):
            if u>>i&1: r^=pc(low[i]&v)&1
        return r
    def mul(P,Q):
        R={}
        for u,a in P.items():
            for v,b in Q.items(): R[u^v]=R.get(u^v,0)+(-a*b if s(u,v) else a*b)
        return {u:a for u,a in R.items() if a}
    return mul
w=World();w.disclose(3,0);mul=alg(w);N=2**len(w.G);made=w.reach();read=[u for u in range(1,N) if not w.q(u)]
assert all(mul({u:1},{u:1})=={0:-1} for u in made) and all(mul({u:1},{u:1})=={0:1} for u in read)
print('4. step 59 world: words that square to -1 (made):',len(made),'; words that square to +1 (readable):',len(read),', all other to each other:',all(w.B(a,b) for a in read for b in read if a!=b))
for J in made:
    keep=[u for u in read if not w.B(u,J)];turned=[u for u in read if w.B(u,J)]
    assert len(keep)==3 and len(turned)==2 and turned[0]^turned[1]==J
    x,y,z=keep;xyz=mul(mul({x:1},{y:1}),{z:1});assert set(xyz)=={J}      # the product of the three is J, up to sign
    for t,a,b,c in itertools.product(range(-3,4),repeat=4):
        P={u:v for u,v in((0,t),(x,a),(y,b),(z,c)) if v};M={u:v for u,v in((0,t),(x,-a),(y,-b),(z,-c)) if v}
        d=t*t-a*a-b*b-c*c
        assert mul(P,M)==({0:d} if d else {})
print('   keep any one made item J: exactly three of the five stay readable, and (t+xX+yY+zZ)(t-xX-yY-zZ) = t^2-x^2-y^2-z^2 on all 2,401 points, for all',len(made),'choices of J')
print('   the product X*Y*Z of the three is J (up to sign): J is the i of the complex numbers')
w0=World();print('   before any disclosure: readable words other than neither:',sum(1 for u in range(1,4) if not w0.q(u)))
print('ALL PASS')
