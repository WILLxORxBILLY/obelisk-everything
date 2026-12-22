"""Exact checks for the comparison rank, turn distances and signed transfer."""
from collections import deque
from itertools import combinations, product
import sympy as s
def rank(rows):
    basis={}
    for x in rows:
        while x:
            b=x.bit_length()-1
            if b not in basis:
                basis[b]=x
                break
            x ^= basis[b]
    return len(basis)
def test_graphs():
    for n in range(1,7):
        edges=list(combinations(range(n),2))
        counts=[0,0,0,0]
        for mask in range(1<<len(edges)):
            rows=[0]*n
            for k,(i,j) in enumerate(edges):
                if (mask>>k)&1:
                    rows[i]|=1<<j
                    rows[j]|=1<<i
            def d(i,j): return (rows[i]>>j)&1
            witness=any((d(a,b)*d(c,f)^d(a,c)*d(b,f)^d(a,f)*d(b,c)) for a,b,c,f in combinations(range(n),4))
            r=rank(rows)
            assert (r>=4)==witness and r%2==0
            counts[r//2]+=1
        print('labels',n,'rank counts 0/2/4/6',*counts)
test_graphs()
# Binary coordinates Z1, X1, Z2, X2
def b(x,y): return bin((((x&5)<<1)|((x&10)>>1))&y).count("1")&1
def t(x,q): return x^q if b(x,q) else x
P=(1,2,9,4,8)
assert all(b(a,c)==(abs(i-j)==1) for i,a in enumerate(P) for j,c in enumerate(P))
def search(menu):
    queue=deque([(1,2)])
    costs={(1,2):0}
    while queue:
        a,c=queue.popleft()
        for q in menu:
            h=(t(a,q),t(c,q))
            if h not in costs:
                costs[h]=costs[a,c]+1
                queue.append(h)
    return costs
for name,menu in [('no bridge', (1,2,4,8)),('five turns', P),('all turns',range(1,16))]:
    costs=search(menu)
    touch=min((v for (a,c),v in costs.items() if b(a,8)),default=None)
    send=costs.get((4,8))
    print(name,'reach X2 from Z1',touch,'transfer ordered frame',send)
    assert (touch,send)=={'no bridge':(None,None),'five turns':(3,9),'all turns':(1,3)}[name]
# Each input axis is represented by its 2x2 Hermitian matrix.
one=s.eye(2); X=s.Matrix([[0,1],[1,0]]); Z=s.diag(1,-1); Y=s.I*X*Z
A,B,C,D,E=[s.kronecker_product(*x) for x in [(Z,one),(X,one),(Z,X),(one,Z),(one,X)]]
paulis={a+b:s.kronecker_product(x,y) for a,x in zip('IXYZ',[one,X,Y,Z]) for b,y in zip('IXYZ',[one,X,Y,Z])}
def label(M):
    for n,x in paulis.items():
        if x==M:return n
        if -x==M:return '-'+n
    raise ValueError(M)
def frame(U,k):
    return [label((U*op*U.H).expand()/2**k) for op in [B,paulis['YI'],A]]
# Use unnormalised matrices with squared scale 2^k, all Gaussian integers.
U=s.eye(4)
controls=dict(zip('ABCDE',[A,B,C,D,E]))
frames=[frame(U,0)]
for k,q in enumerate('CBADCBEDC',1):
    U=((s.eye(4)+s.I*controls[q])*U).expand()
    assert (U.H*U).expand()==2**k*s.eye(4)
    frames.append(frame(U,k))
print('X,Y,Z at steps 0..9',frames)
swap=s.eye(4)[:,[0,2,1,3]]
assert U==(-16-16*s.I)*swap and swap*(A+D)==(A+D)*swap
print('Final unitary = -(1+i)/sqrt(2) * SWAP')
# Five-level charge reference has physical charges -4,-2,0,2,4.
# Restrict every step to a fixed total charge. The three central sectors
# each contain all four logical states. Edge sectors are left alone.
charges=[2,0,0,-2]
for total in [-2,0,2]:
    levels=[total-q for q in charges]
    assert set(levels)<=set(range(-4,5,2))
    for incoming in range(4):
        if charges[incoming]!=total: continue
        for outgoing in range(4):
            if U[outgoing,incoming]!=0: assert levels[outgoing]==0
print('All reachable fixed-total sectors fit 5 levels and restore the reference.')

