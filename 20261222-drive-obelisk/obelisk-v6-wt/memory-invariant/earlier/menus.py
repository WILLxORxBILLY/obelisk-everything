"""Exact two-cell classification. All counts use integers, including Pauli phases."""
from collections import Counter
from itertools import permutations, combinations, product
from functools import reduce
from operator import xor
from math import comb
import json
from pathlib import Path

def parity(x): return bin(x).count('1')%2
def size(x): return bin(x).count('1')
def dual(x): return ((x&0x55)<<1)|((x&0xaa)>>1)
def B(x,y): return parity(dual(x)&y)
def phase(a,b):
    # P(a)P(b) = i^phase P(a+b), P(1)=X, P(2)=Z, P(3)=Y.
    n=0
    while a or b:
        x,y=a%4,b%4
        if x*y and x!=y: n += 1 if (x,y) in [(1,3),(3,2),(2,1)] else -1
        a>>=2; b>>=2
    return n%4

V=range(1,16)
lines=sorted({tuple(sorted((a,b,a^b))) for a,b in combinations(V,2) if not B(a,b)})
ALL=(1<<15)-1
def bit(i):return 1<<i
def subset(m):return [i for i in range(15) if m&bit(i)]
def triples(m):return [lines[i] for i in subset(m)]
def mask(l):return sum(bit(x-1) for x in l)
mm=list(map(mask,lines))
minus=sum(bit(i) for i,(x,y,z) in enumerate(lines) if phase(x,y)==2)
P=14174
G=2587
F=[0,39,41,34,61,16,20,31,46,9,7,6,53,18,22,23]
T=[0,24,58,34,21,13,47,55,32,56,26,2,53,45,15,23]
def witness():
    assert len(set(F))==len(set(T))==16
    for d,x in product(range(16),repeat=2):
        assert B(F[x],T[d])==B(x,d)
    hit=0
    for j,(x,y,z) in enumerate(lines):
        if F[x]^F[y]==F[z] and (phase(F[x],F[y])+2*parity(3&mm[j]))%4==0:
            hit+=bit(j)
    assert hit==P
    # Independent complex-matrix check of all 4096 moments and 10 operator products.
    from verify import matrices,gram,mv,np
    U=matrices(3)
    ops=[U[a]*(-1 if i in (1,2) else 1) for i,a in enumerate(F)]
    for x,y,z in triples(P):
        assert np.array_equal(ops[x]@ops[y],ops[z])
    phi=np.eye(8,dtype=complex).reshape(-1)/np.sqrt(8)
    for d in range(16):
        psi=mv(np.kron(np.eye(8),U[T[d]]),phi)
        L=np.array([mv(np.kron(a.T,np.eye(8)),psi) for a in ops])
        R=np.array([mv(np.kron(np.eye(8),a),psi) for a in ops])
        assert np.allclose(gram(L,R),np.diag([(-1)**B(i,d) for i in range(16)]),atol=1e-12,rtol=0)
    print('Three-qubit certificate: integer phases, 10 products and 4096 calibrated moments passed.')

def forms():
    def ev(a,b):
        return sum(((((a>>i)&(b>>j))^((a>>j)&(b>>i)))&1)<<k for k,(i,j) in enumerate(combinations(range(4),2)))
    ok=[k for k in range(64) if all(not parity(ev(a,b)&k) for a,b,c in triples(P))]
    assert ok==[0,33] and all(parity(33&ev(a,b))==B(a,b) for a,b in product(V,V))
    print('Alternating forms compatible with Petersen lines: zero and the original pairing.')

def symmetries():
    # Build every ordered symplectic basis image.
    for a,b in permutations(V,2):
        if not B(a,b):continue
        rem=[i for i in V if not B(a,i) and not B(b,i)]
        for c,d in permutations(rem,2):
            if not B(c,d):continue
            g=[reduce(xor,(x for i,x in enumerate([a,b,c,d]) if j>>i&1),0) for j in range(16)]
            perm=[lines.index(tuple(sorted(g[x] for x in l))) for l in lines]
            yield g,perm

def transport(m,p):return sum(bit(p[i]) for i in subset(m))
paths=['41 14','81 18','21 289 287e 2875b a75b a741b a31b a31d6 a3c6 a3c42 af42 542 12','c1 1c',
 '84 826 82db 82d5e ad5e ad14e ac4e ac479 ac39 ac318 af18 518 48',
 '24 42','c4 c37 c39e c395b f95b f914b f84b f846d f82d f821c fa1c 51c 4c',
 '28 82','c8 c2a c64a cdb4a 1b4a 1b45f 1b54f 1e4f 1e43c 1e7c 19c 8c',
 'c2 c64 c651 cdb51 1b51 1b5dc 15bdc 156c 46c 2c']
def closure():
    gen={1,4,8,2,12}
    pairs=set()
    words=[]
    for line in paths:
        path=[tuple(int(c,16) for c in s) for s in line.split()]
        assert len(path[0])==2 and path[0]==path[-1][::-1]
        pairs.add(tuple(sorted(path[0])))
        words.append(path)
        for a,b in zip(path,path[1:]):
            if len(a)>len(b):a,b=b,a
            if len(a)==len(b):
                assert any(a[:i]+(a[i+1],a[i])+a[i+2:]==b and
                      any(set(a[i:i+2])<=set(l) for l in triples(P+1)) for i in range(len(a)-1))
            else:
                assert any(b[:i]+(b[i]^b[i+1],)+b[i+2:]==a and
                     any(set(b[i:i+2])<=set(l) and b[i]!=b[i+1] for l in triples(P+1)) for i in range(len(b)-1))
    assert pairs==set(combinations(sorted(gen),2))
    for _ in range(15):
        for l in triples(P+1):
            if len(set(l)&gen)>=2:gen.update(l)
    assert gen==set(V)
    print('Petersen plus one: all 10 generator commutations verified and all 15 labels generated.')
    return words

def check_graph():
    # Cycle v0..4, spokes v_i to v_{5+i}, inner star.
    neighbors={i:{j for j in subset(P) if i!=j and mm[i]&mm[j]} for i in subset(P)}
    for c in permutations(subset(P),5):
        if all(c[(i+1)%5] in neighbors[a] for i,a in enumerate(c)):
            inner=[next(iter(neighbors[a]-set(c))) for a in c]
            if len(set(inner))==5 and all(inner[(i+2)%5] in neighbors[a] for i,a in enumerate(inner)):
                assert all(len(v)==3 for v in neighbors.values())
                return list(c)+inner
    raise AssertionError
def run():
    assert __debug__
    assert len(lines)==15
    assert all(phase(x,y)%2==0 for x,y,z in lines)
    # Sign choice on both stations is fixed across all questions.
    good={}
    for s in range(1<<15):
        fail=minus^sum(bit(i) for i,row in enumerate(mm) if parity(s&row))
        good.setdefault(ALL^fail,s)
    assert len(good)==1024
    # Assign a witness to every subset of every feasible maximal positive set.
    decoded={}
    for allowed,s in good.items():
        sub=allowed
        while True:
            decoded.setdefault(sub,s)
            if not sub:break
            sub=(sub-1)&allowed
    # Independently list every odd-sign dependency.
    forb=[u for u in range(1<<15) if parity(minus&u) and reduce(xor,(mm[i] for i in subset(u)),0)==0]
    assert Counter(map(size,forb))=={6:10,10:6}
    syms=list(symmetries())
    assert len(syms)==720
    orbits=[{transport(a,s) for _,s in syms} for a in (G,P,P+1)]
    grids,pets,extras=orbits
    assert (len(grids),len(pets),len(extras))==(10,6,30)
    assert grids|pets==set(forb)
    assert extras=={p|bit(i) for p in pets for i in subset(ALL^p)}
    assert all(size(g&~p)==2 for g in grids for p in pets)
    counts=Counter()
    for m in range(1<<15):
        g=any(m&v==v for v in grids)
        p=any(m&v==v for v in pets)
        assert (m in decoded)==(not g and not p)
        assert not (p and not g and m not in pets|extras)
        counts[(size(m),2 if m in decoded else 3 if m in pets else 4)]+=1
    assert [sum(counts[k,c] for k in range(16)) for c in [2,3,4]]==[28626,6,4136]
    print('720 symplectic maps. Odd dependencies: 10 grids and 6 Petersen menus.')
    print('lines | 2 qubits | 3 qubits | 4 qubits')
    for k in range(16):
        row=[counts[k,c] for c in (2,3,4)]
        assert sum(row)==comb(15,k)
        print(k,*row,sep=' | ')
    print('total | 28626 | 6 | 4136')
    witness();forms();closure()
    order=check_graph()
    print('Petersen cycle and star, zero-based line IDs:',order)
    mapping={str(a):next(g for g,s in syms if transport(P,s)==a) for a in sorted(pets)}
    data=dict(lines=lines,grid=G,core=P,order=order,grids=sorted(grids),pets=sorted(pets),maps=mapping,embed=F,shift=T,
              counts=[[counts[k,c] for c in [2,3,4]] for k in range(16)])
    return data
if __name__=='__main__':
    data=run()
    assert json.loads(Path('menus.json').read_text())==json.loads(json.dumps(data))
