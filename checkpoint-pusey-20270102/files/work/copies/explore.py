import itertools, numpy as np, random
from fractions import Fraction as F
P={'I':np.eye(2,dtype=complex),'X':np.array([[0,1],[1,0]],complex),'Y':np.array([[0,-1j],[1j,0]]),'Z':np.diag([1,-1]).astype(complex)}
def kr(w):
    m=np.eye(1)
    for c in w: m=np.kron(m,P[c])
    return m
def stab_rows(n):
    """all stabilizer states of n qubits as list of dict word->sign, via random generation closure"""
    words=[''.join(t) for t in itertools.product('IXYZ',repeat=n)]
    idx={w:i for i,w in enumerate(words)}
    T={('I',c):(1,c) for c in 'IXYZ'}; 
    for c in 'IXYZ': T[(c,'I')]=(1,c); T[(c,c)]=(1,'I')
    for a,b,c in(('X','Y','Z'),('Y','Z','X'),('Z','X','Y')): T[(a,b)]=(1j,c); T[(b,a)]=(-1j,c)
    def mul(u,v):
        s=u[0]*v[0]; r=''
        for a,b in zip(u[1],v[1]): k,c=T[(a,b)]; s*=k; r+=c
        return (s,r)
    def comm(u,v): return sum(1 for a,b in zip(u,v) if a!='I' and b!='I' and a!=b)%2==0
    # enumerate maximal isotropic groups
    groups=set()
    def rec(gr):
        if len(gr)==2**n: groups.add(frozenset(gr)); return
        seen=set(gr)
        for w in words:
            if w in seen or not all(comm(w,g) for g in gr): continue
            new=[mul((1,g),(1,w))[1] for g in gr]; full=frozenset(gr)|frozenset(new)
            if full in done: continue
            done.add(full); rec(full)
    done=set(); rec(frozenset(['I'*n]))
    return words,idx,groups,mul
words,idx,groups,mul=stab_rows(2); print('2-qubit groups',len(groups),'states',len(groups)*4)
# one pair: two copies
rng=np.random.default_rng(1)
def signs(gr,n):
    gens=[];span={'I'*n:1}
    for w in gr:
        if w in span: continue
        gens.append(w)
        new={}
        for g,s in span.items():
            k,r=mul((s,g),(1,w)); new[r]=k.real
        span.update(new)
    return gens,span
def allstates(groups,n):
    out=[]
    for gr in groups:
        gens,span=signs(sorted(gr),n)
        base={w:span[w] for w in span}
        # characters
        G=len(gens)
        coords={'I'*n:0}
        for i,g in enumerate(gens):
            for w in list(coords): coords[mul((1,w),(1,g))[1]]=coords[w]|(1<<i)
        for ch in range(1<<G):
            out.append({w:base[w]*(-1)**bin(coords[w]&ch).count('1') for w in base})
    return out
S2=allstates(groups,2); print(len(S2))
def two_copy_min_1(r):
    c={'I':1,'X':r[0],'Y':r[1],'Z':r[2]}
    return min(sum(s*c[w[0]]*c[w[1]] for w,s in st.items()) for st in S2)
ok=True
for _ in range(4000):
    r=rng.uniform(-1,1,3); m=two_copy_min_1(r); 
    if (m>=-1e-12)!=(r@r<=1+1e-12): ok=False; print(r,m,r@r)
print('two copies of one pair refuse exactly the tables outside the ball:',ok)
print('table 1,1,1:',two_copy_min_1(np.ones(3)))
