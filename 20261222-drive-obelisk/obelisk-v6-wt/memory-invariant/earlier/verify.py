"""Independent finite controls. Python 3 and NumPy. No data or network required."""
from itertools import permutations,product,combinations
from collections import Counter
from math import factorial,comb
import numpy as np

def mv(a,b):
    return np.einsum('ij,j->i', a,b,optimize=False)

def gram(a,b):
    return np.einsum('ik,jk->ij',a.conj(),b,optimize=False)


def weight(a):
    return bin(a).count("1")
def dot(x,y):
    return weight(x&y)%2
def dual(x):
    # Exchange the two bits within each cell.
    return ((x&0x55555555)<<1) | ((x&0xaaaaaaaa)>>1)
def B(x,y):
    return dot(x,dual(y))
def flip(u,x):
    return x^u if B(u,x) else x

def exposure(n):
    N=4**n
    V=range(N)
    for x in V:
        for y in V:
            if x==y: continue
            base=Counter((B(x,p),B(y,p)) for p in V)
            # A shift flips the second answer, or leaves it alone.
            for s in {B(y,d) for d in V}:
                assert Counter((B(x,p),B(y,p)^s) for p in V)==base
    for u in range(1,N):
        moved=[x for x in V if flip(u,x)!=x]
        groups={tuple(B(x,d) for x in moved) for d in V}
        assert len(groups)==N and len(moved)==N//2
        for x in moved:
            y=flip(u,x)
            for p in V:
                assert B(x,p)==B(y,flip(u,p))
    print(f'{n} cells: {N} offsets invisible before intervention, all separated by each of {N-1} flips')

def routes(r):
    # Plain dot products run through all linear questions in any rank.
    N=2**r
    V=range(N)
    masks=[sum(dot(x,p)<<p for p in V) for x in V]
    seen=set()
    residues=set()
    for f in permutations(V):
        col=[0]*N
        for j in range(r):
            col[1<<j]=sum(((f[p]>>j)&1)<<p for p in V)
        for y in range(1,N):
            col[y]=col[y & -y]^col[y&(y-1)]
        table=bytes(weight(masks[x]^col[y]) for x in V for y in V if x!=y)
        assert all(c%2==0 for c in table)
        seen.add(table)
        if f[0]==0:
            residues.add(tuple(weight(masks[1<<i]^col[1<<j])%4 for i in range(r) for j in range(r)))
    assert len(seen)==factorial(N)-N+1
    assert len(residues)==(6 if r==2 else 2**(r*r))
    print(f'rank {r}: {factorial(N)} routes, {len(seen)} off-diagonal signatures, {len(residues)} anchored mod-four signatures')

def matrices(n):
    unit=np.eye(2,dtype=complex)
    X=np.array([[0,1],[1,0]],complex)
    Z=np.diag([1,-1])
    single=[unit,X,Z,1j*X@Z]
    basis=[np.ones((1,1),complex)]
    for _ in range(n):
        basis=[np.kron(a,b) for a in basis for b in single]
    return basis

def quantum(n):
    N=4**n
    q=2**n
    P=matrices(n)
    phi=np.eye(q,dtype=complex).reshape(-1)/np.sqrt(q)
    steered=np.array([mv(np.kron(a.T,np.eye(q)),phi) for a in P])
    assert np.allclose(gram(steered,steered),np.eye(N))
    for d in range(N):
        psi=mv(np.kron(np.eye(q),P[d]),phi)
        left=np.array([mv(np.kron(a.T,np.eye(q)),psi) for a in P])
        right=np.array([mv(np.kron(np.eye(q),a),psi) for a in P])
        assert np.allclose(gram(left,right),np.diag([(-1)**B(y,d) for y in range(N)]))
    print(f'{n} cells: direct complex matrices passed {N**3} signed moments including marginals')
    # Factorized hybrid: explicit random classical shares, quantum part already checked.
    for s in range(n+1):
        m=4**s
        h=N//m
        key=np.array([[(-1)**B(a,t) for t in range(h)] for a in range(h)],dtype=np.int64)
        for d in range(N):
            cls=key@key[:,np.arange(h)^(d//m)].T
            qm=np.diag([(-1)**B(y,d%m) for y in range(m)])
            assert np.array_equal(np.kron(cls,qm),h*np.diag([(-1)**B(y,d) for y in range(N)]))
        print(f'  {s} Bell pairs: local dimension {h*2**s}, {h} classical shares per side')

def noisy_control():
    C=[[(-1)**B(x,p) for p in range(1,16)] for x in range(16)]
    G=[[sum(a*b for a,b in zip(l,r)) for r in C] for l in C]
    assert all(G[x][y] == (15 if x==y else -1) for x in range(16) for y in range(16))
    for a,b in combinations(range(1,16),2):
        if B(a,b)==0:
            assert all(x*y==z for x,y,z in zip(C[a],C[b],C[a^b]))
    print("15-state control: every off-diagonal moment = -1/15, all compatible checks exact")

def replay():
    P=matrices(2)
    V=range(1,16)
    lines=sorted({tuple(sorted((a,b,a^b))) for a,b in combinations(V,2) if not B(a,b)})
    assert len(lines)==15
    masks=[]
    base=0
    for i,(a,b,c) in enumerate(lines):
        masks.append(sum(1<<(x-1) for x in [a,b,c]))
        sign=P[a]@P[b]@P[c]
        if np.allclose(sign,-np.eye(4)): base |= 1<<i
        else: assert np.allclose(sign,np.eye(4))
    hist=Counter(sum(dot(m,t)^((base>>i)&1) for i,m in enumerate(masks)) for t in range(2**15))
    assert min(hist)==3==weight(base)
    # Check every possible alternating commutator, including degenerate ones.
    def columns(a,b):
        return sum((((a>>i)&(b>>j))^((a>>j)&(b>>i)))%2<<z
                   for z,(i,j) in enumerate(combinations(range(4),2)))
    alts=Counter(sum(dot(k,columns(a,b)) for a,b,c in lines) for k in range(64))
    nd=[k for k in range(64) if all(any(dot(k,columns(a,b)) for b in V) for a in V)]
    counts=Counter(sum(dot(k,columns(a,b)) for a,b,c in lines) for k in nd)
    print("Nondegenerate forms:",sorted(counts.items()))
    assert len(nd)==28 and counts[0]==1 and min(k for k in counts if k>0)==8
    print('2 cells: lines violated by 32768 choices of signs:',sorted(hist.items()))
    print('2 cells: anticommuting lines for 64 alternating forms:',sorted(alts.items()))
    print('Canonical sign conflicts:',[line for i,line in enumerate(lines) if (base>>i)&1])
    # For each of the 15 lines measure two commuting signs at the left,
    # report their product as the third. Verify all three audits using Born probabilities.
    phi=np.eye(4,dtype=complex).reshape(-1)/2
    failures=0.
    for a,b,c in lines:
        for l,r in product([1,-1],repeat=2):
            joint=(np.eye(4)+l*P[a].T)@(np.eye(4)+r*P[b].T)/4
            for x,g in [(a,l),(b,r),(c,l*r)]:
                fail=np.kron(joint,(np.eye(4)-g*P[x])/2)
                failures+=(np.vdot(phi,mv(fail,phi))).real
    assert abs(failures-3)<1e-12
    print('Born-rule error with exact one-question calibration: 3 / 45 = 1 / 15')

if __name__=='__main__':
    assert __debug__, 'do not disable assertions'
    for n in (1,2,3): exposure(n)
    for r in (2,3): routes(r)
    for n in (1,2,3): quantum(n)
    replay()
    noisy_control()
