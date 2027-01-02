"""Read just the flat response file. No transition list, feature columns or gates."""
from collections import Counter
from pathlib import Path
from itertools import permutations
import math,struct

def compose(*pp):
    a=pp[0]
    for b in pp[1:]:a=[b[x] for x in a]
    return a

def inv(p):
    a=[0]*len(p)
    for i,j in enumerate(p):a[j]=i
    assert all(p[a[i]]==i for i in range(len(p)))
    return a

def cycles(p):
    s=set()
    for x in range(len(p)):
        if x in s:continue
        c=[]
        while x not in s:
            c.append(x);s.add(x);x=p[x]
        assert x==c[0]
        if len(c)>1:yield c

def machine(data):
    w=struct.unpack('<8192Q',data)
    dest=[v>>48&1023 for v in w]
    keys=[k for k in range(1024) if any(dest[k*8+j]!=k for j in range(8))]
    ids=[8*k+j for k in keys for j in range(8)]
    index={s:i for i,s in enumerate(ids)}
    changed=[i for i,v in enumerate(dest) if v!=i>>3]
    assert all((v>>47&1)==(dest[i]!=i>>3) for i,v in enumerate(w))
    incidence=Counter(i%8 for i in changed)
    pop,=[j for j,n in incidence.items() if n==len(keys)-1]
    idle=[j for j in range(8) if not incidence[j]]
    assert len(idle)==2
    R=[]
    for i in ids:
        s=i>>3;t=dest[i]
        if s==t:R.append(index[i]);continue
        j,=[k for k in range(8*t,8*t+8) if dest[k]==s]
        assert (i%8==pop)!=(j%8==pop)
        assert (w[i]>>58&31)==1<<(j%8 if i%8==pop else i%8)
        assert w[i]>>63==(i%8==pop)
        R.append(index[j])
    assert inv(R)==R
    root,=[i for i,s in enumerate(keys) if dest[8*s+pop]==s]
    for k in keys:
        x=k;path=set()
        while x!=keys[root]:
            assert x not in path
            path.add(x);x=dest[x*8+pop]
    return w,dest,ids,R,keys,root,pop,idle

def profile(base,generators):
    c=base;sizes=[]
    while True:
        sizes.append(len(set(c)))
        table={};q=[]
        for i,x in enumerate(c):
            s=(x,*(c[g[i]] for g in generators))
            q.append(table.setdefault(s,len(table)))
        if len(table)==sizes[-1]:return sizes
        c=q

def alias(xs):return max(Counter(xs).values())
def rawcuts(w,dest,ids,keys):
    for active in [False,True]:
        rows=ids if active else range(len(w))
        out=[w[i] for i in rows]
        print('live' if active else 'all','immediate response rows',len(set(out)), 'key-classes',len({tuple(w[i:i+8]) for i in rows if i%8==0}))
        print('inverse fibres: next alone, with request, reply alone, with request',
              alias(dest[i] for i in rows),alias((dest[i],i%8) for i in rows),
              alias(out),alias((w[i],i%8) for i in rows))
        assert alias((w[i],i%8) for i in rows)==1
        assert alias(dest[i] for i in rows)==8
    nxt=[[keys.index(dest[8*k+j]) for k in keys] for j in range(8)]
    print('state success panel refinement',profile([tuple(w[k*8+j]>>47&1 for j in range(8)) for k in keys],nxt))
    print('state 47-bit refinement',profile([w[k*8]&((1<<47)-1) for k in keys],nxt))
    assert profile([tuple(w[k*8+j]>>47&1 for j in range(8)) for k in keys],nxt)[-1]==len(keys)
    print('success slots by request',sorted(Counter(i%8 for i in ids if w[i]>>47&1).items()))

def connect(n,triple,gg):
    parent=list(range(n))
    def rep(x):
        while x!=parent[x]:
            parent[x]=parent[parent[x]];x=parent[x]
        return x
    todo=[(triple[0],triple[1]),(triple[0],triple[2])];used=0
    while todo:
        x,y=todo.pop();a=rep(x);b=rep(y)
        if a==b:continue
        parent[a]=b;used+=1
        for g in gg:todo.append((g[x],g[y]))
    return n-used

def discover(A,B,R):
    x=compose(R,A)
    C=list(cycles(x))
    e,h=min(((e,frozenset(i for c in C if e%len(c) for i in c)) for e in range(1,21)),
              key=lambda t:len(t[1]) or len(A)+1)
    P=compose(*([R,A]*e))
    assert h=={i for i,j in enumerate(P) if j!=i}
    print('seed exponent',e,'cycle lengths and counts',sorted(Counter(map(len,cycles(P))).items()))
    todo={h:''};seen={h};gg={'A':A,'B':B,'R':R}
    while todo:
        nxt={}
        for supp,w in todo.items():
            for sym,g in gg.items():
                y=frozenset(g[i] for i in supp)
                if y in seen:continue
                u=w+sym
                if len(h&y)==1:
                    print('shift',u,'single overlap',sorted(h&y))
                    U=compose(*(gg[z] for z in u))
                    Q=compose(inv(U),P,U)
                    C,=cycles(compose(P,Q,inv(P),inv(Q)))
                    assert len(C)==3
                    print('calls including inverses',8*e+4*len(u),'using B^6 instead of inverse',8*e+4*len(u)+10*u.count('B'))
                    return C
                nxt[y]=u;seen.add(y)
        todo=nxt
    raise ValueError('no short isolated triple')

def groups(w,ids,R,keys,root,pop,idle):
    N=len(ids);I=list(range(N))
    def perm(f):return [i//8*8+f(i%8) for i in I]
    A=perm(lambda i:i^1)
    B=perm(lambda i:((i<<1)&7)^(3 if i&4 else 0))
    assert compose(*([B]*7))==I
    assert all(sum(len(c)-1 for c in cycles(g))%2==0 for g in [A,B,R])
    print('live, root, pop, idle',len(keys),keys[root],pop,idle)
    z=discover(A,B,R)
    print('isolated live and raw triples',z,[ids[i] for i in z])
    assert connect(N,z,[A,B,R])==1
    print('conjugate triple components',1)
    def swap(i,j):return perm(lambda k:j if i==k else i if j==k else k)
    p=swap(pop,idle[0]);q=swap(*idle)
    c=compose(R,p,R,p)
    h=compose(q,c,q,inv(c))
    global_cycles=compose(q,p,q,p)
    c0,=cycles(compose(h,inv(global_cycles)))
    assert set(c0)=={root*8+j for j in [pop,*idle]}
    print('global-swap localization on raw indices',[ids[i] for i in c0])
    children=[[] for _ in keys]
    for i,j in enumerate(R):
        if j!=i and i%8!=pop:children[i//8].append((i%8,j//8))
    fifo=[root]
    for x in fifo:fifo.extend(y for a,y in children[x])
    assert sorted(fifo)==list(range(len(keys)))
    m=0
    for tail in permutations(range(1,8)):
        order=(0,*tail);ix=[order.index(j) for j in range(8)]
        offset=[0]*len(keys)
        for x in fifo:
            for a,y in children[x]:
                offset[y]=(offset[x]+ix[a]-ix[pop])%8
        assert all((offset[i//8]+ix[i%8]-offset[j//8]-ix[j%8])%8==0 for i,j in enumerate(R))
        m+=1
    print('one-generator cyclic presentations excluded',m)
    sensor=[w[i]>>47&1 for i in ids]
    assert len(set(sensor))==2 and sum(sensor)%2==0
    h=profile(sensor,[R,A,B]);assert h[-1]==N
    print('closed success refinement',h)
    print('omit R',profile(sensor,[A,B])[-1],'omit B',profile(sensor,[A,R])[-1],'omit A',profile(sensor,[B,R])[-1])
    return A,B

def price(keys):
    cols=[sum((k>>j&1)<<i for i,k in enumerate(keys)) for j in range(10)]
    n=len(keys);one=(1<<n)-1
    piv={}
    def add(x):
        while x and x.bit_length() in piv:x^=piv[x.bit_length()]
        if not x:return False
        piv[x.bit_length()]=x;return True
    atoms=[one]+cols
    assert all(add(x) for x in atoms)
    for y in atoms:
        for z in cols:
            if add(y&z):atoms.append(y&z)
    assert len(atoms)==n
    print('key-only encoder',len(atoms)-len(cols)-1,'products')
    for i in range(1,n):
        if atoms[i].bit_count()%2:atoms[i]^=one
    make=lambda x:sum(255<<(i*8) for i in range(n) if x>>i&1)
    kcols=list(map(make,atoms))
    rcols=[sum((i>>h&1)<<i for i in range(n*8)) for h in range(3)]
    piv.clear();assert all(add(x) for x in kcols+rcols)
    generated=0
    for i,y in enumerate(kcols):
        M=[y]
        for s in range(1,8):
            if s==7 and i==0:continue
            j=s.bit_length()-1
            v=M[s^(1<<j)]&rcols[j];M.append(v)
            assert not v.bit_count()%2
            if i==0 and not s&(s-1):continue
            assert add(v);generated+=1
    assert len(piv)==8*n-1
    assert add(rcols[0]&rcols[1]&rcols[2])
    print('additional mixed/request products',generated,'total for success',generated+len(atoms)-11,'odd view adds one')

def turns(N,gg):
    mask=(1<<N)-1;bank=set()
    for name,g in zip('RAB',gg):
        ops=[(1<<c[0])^(1<<x) for c in cycles(g) for x in c[1:]]
        bank.update(ops)
        # Test all clean singletons. Every hidden two-subset then follows by linearity.
        for i,j in enumerate(g):
            x=1<<i
            for a in ops:
                if (x&a).bit_count()&1:x^=a
            assert x==1<<j
        print(name,len(ops),'fixed swaps, all',N,'columns')
    print('installed actors in those words',len(bank))
    assert all(v.bit_count()==2 and ((v&mask).bit_count()&1)==0 for v in bank)
    a,b=1787,61
    assert a+b==N
    for p in [a,b]:
        assert all(p%j for j in range(2,math.isqrt(p)+1))
        assert next(i for i in range(1,p) if pow(2,i,p)==1)==p-1
    print('orbit lengths',a-1,b-1,'shared block',math.lcm(a-1,b-1),'hidden optimum',N-2,'clean optimum',N)

if __name__=='__main__':
    if not __debug__:raise ValueError('enable assertions')
    w,dest,ids,R,keys,root,pop,idle=machine((Path(__file__).resolve().parents[1]/'raw.bin').read_bytes())
    rawcuts(w,dest,ids,keys)
    A,B=groups(w,ids,R,keys,root,pop,idle)
    price(keys)
    turns(len(ids),[R,A,B])
