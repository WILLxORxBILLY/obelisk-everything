"""Hold every fact that can be held together. What is left? See related/What-is-left.md. Plain Python.
n witnesses (started pairs); a word is 2 bits for each witness, packed in one number: 00 neither, 01 u, 10 v, 11 u+v."""
import itertools,random
pc=lambda x:bin(x).count('1')
def setup(n):
    lo=sum(1<<(2*i) for i in range(n))
    B=lambda a,b:pc((a&lo)&((b>>1)&lo))+pc(((a>>1)&lo)&(b&lo))&1
    size=lambda a:pc((a|a>>1)&lo)
    return B,size
def full_sets(n):               # every set of facts that cannot be enlarged, as a span; each is made once
    B,size=setup(n);R=[a for a in range(1,4**n) if size(a)%2==0];out=[]
    def rec(sp,c,last):
        s=set(sp);nxt=[r for r in c if r not in s]
        if not nxt: out.append(tuple(sp));return
        for v in nxt:
            if v>last:
                new=[x^v for x in sp]
                if min(new)==v: rec(sp+new,[r for r in nxt if not B(r,v)],v)
    rec([0],R,0);return out
def left(n,sp):                 # words silent to every fact, with the facts divided out
    B,size=setup(n);g=[x for x in sp if x];cl={}
    for a in range(4**n):
        if not any(B(a,x) for x in g):
            m=min(a^x for x in sp);cl.setdefault(m,[]).append(a)
    cl.pop(0);return cl
for n in(1,2,3,4,5):
    B,size=setup(n);F=full_sets(n);kinds={}
    for sp in (F if n<5 else F[::25]):
        L=left(n,sp);assert len(L)==(3 if n%2 else 0)
        assert all(size(a)%2 for c in L.values() for a in c)                       # everything left acts
        assert all(B(a,b) for a,b in itertools.combinations(L,2))                  # and is other to everything else left
    for sp in F: k=min((size(x) for x in sp if x),default=0);kinds[k]=kinds.get(k,0)+1
    print(f'1. {n} witnesses: {len(F)} full sets of facts, each with {len(F[0]).bit_length()-1} independent facts; left over:',('one witness' if n%2 else 'nothing'),'; smallest fact in the set -> how many sets:',dict(sorted(kinds.items())))
    if n==5: five=[sp for sp in F if min(size(x) for x in sp if x)==4]
# 2. the five
n=5;B,size=setup(n);sp=five[0];L=left(n,sp)
low=[a for a in range(1,4**n) if size(a)<=2]
for sp in five[::40]:
    assert all(any(B(a,x) for x in sp) for a in low)
    assert all(min(size(a) for a in c)==3 for c in left(n,sp).values())
print('2. five witnesses, facts that all need four of them:',len(five),'sets. No word about one or two witnesses leaves the facts alone; each of the three meanings left over needs at least three')
# 3. six witnesses: complete knowledge in which every fact needs four
sp=five[0];c=sorted(left(n,sp));u,v=c[0],c[1];B6,s6=setup(6)
six=list(sp)
for g in(u|1<<10,v|2<<10): six+=[x^g for x in six]
assert len(set(six))==64 and all(not B6(a,b) for a in six for b in six) and all(s6(x)%2==0 for x in six)
print('3. six witnesses: the left-over witness of five, translated into a sixth: 6 facts, nothing left, smallest fact touches',min(s6(x) for x in six if x),'witnesses; sizes:',{k:sum(s6(x)==k for x in six) for k in(4,6)})
# 4. a witness made of three that share one meaning
B3,s3=setup(3);sp=[0,0b0101,0b010100,0b010001];L=left(3,sp)
print('4. three that share u: the left-over witness has meanings that need at least',sorted(min(s3(a) for a in c) for c in L.values()),'witnesses')
# 5. worlds grown from one witness by disclosures: hold every fact; what is left?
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
    def q(s,u): return (pc(u)+sum(pc(g&u&((1<<i)-1)) for i,g in enumerate(s.G) if u>>i&1))&1
rng=random.Random(7)
for k in(0,1,2,3):
    for _ in range(12):
        w=World()
        for _ in range(k):
            m=rng.choice([x for x in range(1,2**len(w.G)) if w.q(x)])
            while True:
                e=rng.getrandbits(len(w.G))
                if pc(e&m)%2==0: break
            w.add(sum(w.B(1<<i,m)<<i for i in range(len(w.G))));j=len(w.G);w.add(1<<(j-1)|e)
        N=2**len(w.G);sp=[0];c=[x for x in range(1,N) if not w.q(x)]
        while c: v=rng.choice(c);sp+=[x^v for x in sp];s=set(sp);c=[x for x in c if x not in s and not w.B(x,v)]
        g=[x for x in sp if x];rest={min(a^x for x in sp) for a in range(N) if not any(w.B(a,x) for x in g)}-{0}
        assert len(sp)!=2**k and len(rest)==3 and all(w.q(a) for a in rest) and all(w.B(a,b) for a,b in itertools.combinations(rest,2))
    print(f'5. grown from one witness, {k} disclosures, every fact held (12 random ways): exactly one witness is left')
print('ALL PASS')
