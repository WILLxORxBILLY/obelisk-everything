"""Independent finite tests. Structural and count checks exact, floating tolerances explicit."""
from itertools import combinations,product
from collections import Counter
from pathlib import Path
import json,math
import numpy as np
import mpmath as mp
import sympy as sy
from scipy.linalg import eigh
assert __debug__
# Edge parity test without using any lift theorem.
edges=[(x,i) for x in range(8) for i in range(3) if not x>>i&1]
spectrum=Counter()
for f in range(4096):
    b={e:(f>>j)&1 for j,e in enumerate(edges)}
    q=[set(),set()]
    for i,j in combinations(range(3),2):
        for s in (0,7-(1<<i)-(1<<j)):
            q[int(s!=0)].add(b[s,i]^b[s,j]^b[s+(1<<i),j]^b[s+(1<<j),i])
    if all(len(x)==1 for x in q):spectrum[tuple(x.pop() for x in q)]+=1
assert spectrum=={(0,0):128,(1,1):128}
print('4096 binary lifts on the three-cube, symmetric disagreement classes',spectrum)

# Test switchability in the two-particle sector by actual sign propagation, vs union of paths.
def balanced(n,es):
    adj={s:[] for s in combinations(range(n),2)}
    for i,j in es:
        for k in range(n):
            if k in (i,j):continue
            s,t=tuple(sorted((i,k))),tuple(sorted((j,k)))
            value=int(i<k<j)
            adj[s].append((t,value));adj[t].append((s,value))
    colors={}
    for s in adj:
        if s in colors:continue
        colors[s]=0;todo=[s]
        while todo:
            x=todo.pop()
            for y,v in adj[x]:
                g=colors[x]^v
                if y not in colors:colors[y]=g;todo.append(y)
                elif colors[y]!=g:return False
    return True
def paths(n,es):
    parts=[{i} for i in range(n)]
    deg=[0]*n
    for i,j in es:
        deg[i]+=1;deg[j]+=1
        if max(deg)>2 or parts[i] is parts[j]:return False
        merged=parts[i]|parts[j]
        for k in merged:parts[k]=merged
    return True
for n in range(2,7):
    edges=list(combinations(range(n),2))
    top=total=0
    for mask in range(1<<len(edges)):
        es=[e for i,e in enumerate(edges) if (mask>>i)&1]
        ok=balanced(n,es)
        assert ok==paths(n,es)
        total+=ok;top+=ok and len(es)==n-1
    assert top==math.factorial(n)//2
    print('n,graphs,balanced,maximal',n,1<<len(edges),total,top)

# Orthogonal mode formula vs exact raw native walk counts including sector and marked moments.
mp.mp.dps=88
modes=[2*mp.cos(mp.pi*k/9) for k in range(1,9)]
subsets=[(len(S),mp.fsum(modes[k] for k in S)) for j in range(9) for S in combinations(range(8),j)]
for row in json.loads(Path('data/counts.json').read_text()):
    m=row['m']
    def exact(x,y):assert abs(x-y)<mp.mpf('1e-49')
    for k,q in enumerate(row['sectors']):exact(mp.fsum((1+v)**(2*m) for j,v in subsets if j==k),q)
    exact(mp.fsum((1+v)**(2*m+1) for j,v in subsets),row['Z']+row['marked'])
print('81 sector moments and 9 adjacent-depth identities vs native table, residual < 1e-49')

def ops(n):
    def kron(seq):
        M=np.ones((1,1),dtype=int)
        for x in seq:M=np.kron(M,x)
        return M
    I=np.eye(2,dtype=int);Z=np.diag([1,-1]);R=np.array([[0,0],[1,0]])
    D=np.stack([kron([Z]*j+[R]+[I]*(n-j-1)) for j in range(n)])
    A=sum(x@y.T+y@x.T for x,y in zip(D,D[1:]))
    for i,x in enumerate(D):
        for j,y in enumerate(D):
            assert not (x@y+y@x).any()
            assert np.array_equal(x@y.T+y.T@x,int(i==j)*np.eye(2**n))
    return D,A
def trace_norm(X):return abs(np.linalg.eigvalsh(X)).sum()/2
def cut(X,n,k,l):
    a,b,c=2**k,2**l,2**(n-k-l)
    return np.einsum('abcadc->bd',X.reshape(a,b,c,a,b,c))
for n in [2,4,6,8]:
    D,A=ops(n)
    e,V=eigh(A)
    L=e[-1];lam=1+L;state=np.outer(V[:,-1],V[:,-1])
    assert abs(lam-1/np.sin(np.pi/(2*n+2)))<1e-12
    assert abs(L-e[-2]-2*np.sin(np.pi/(2*n+2)))<1e-12
    # Rank-one restricted orbital test, remove highest sine mode.
    v=np.sqrt(2/(n+1))*np.sin(np.pi*np.arange(1,n+1)/(n+1))
    z=(np.einsum('i,ijk->jk',v,D).T@V[:,-1])
    delta=np.outer(z,z)-state
    for m in (0,1,n,n*n,3*n*n):
        weights=((1+e)/lam)**(2*m)
        rho=(V*(weights/weights.sum()))@V.T
        assert abs(trace_norm(rho-state)-(1-1/weights.sum()))<1e-11
        for l in range(1,n+1):
            for k in range(n-l+1):
                if m==0:assert abs(trace_norm(cut(delta,n,k,l))-v[k:k+l]@v[k:k+l])<1e-11
                t=trace_norm(cut(rho-state,n,k,l))
                if l==1:assert t<1e-11
                if m:assert t<=np.exp(-4*m/lam)+2*l/(n+1)/np.sinh(4*m/lam/(n+1))+1e-11
    assert abs((np.diag(state)*np.diag(A)).sum())<1e-13
    # Alternative stutters and the pure opposite-sea countermodel.
    lazy=A+np.diag(n-A.sum(axis=1))
    assert sum(abs(np.linalg.eigvalsh(lazy)-n)<1e-11)==n+1
    assert np.allclose(V[:,0]**2,V[:,-1]**2,atol=1e-12)
    print('Full CAR, Fock marginals, opposite sea and stutter controls n',n)

# Evaluate the packet test in the full algebra, no eigenvectors used to build coefficients.
def packets(n,r):
    H=sy.Matrix(n,n,lambda i,j:int(abs(i-j)==1))
    def P(H):
        R=sy.eye(n)
        for h in range(n.bit_length()+1):R=R*(sy.eye(n)+2**h*H)**(2*r)
        return R
    x,y=P(H),P(-H)
    b=(x+y).det()
    adj=(x+y).adjugate()
    X,Y=x*adj,y*adj
    assert X+Y==b*sy.eye(n)
    return X,Y,b
for n in (4,6,8):
    D,A=ops(n);L=1/np.sin(np.pi/(2*n+2))-1
    for r in (1,2,4):
        X,Y,b=packets(n,r)
        print('integer filters n,r,max coefficient bits',n,r,max(abs(int(k)).bit_length() for k in X))
        if n==8:continue
        U=np.zeros_like(A,dtype=float)
        for F,T in [(X,D),(Y,D.transpose(0,2,1))]:
            for u in np.array(F/b,dtype=float).T:
                Q=np.einsum('i,ijk->jk',u,T)
                U+=Q.T@(A@Q-Q@A)
        U=(U+U.T)/2
        d=9.**(-r)
        gap=U+2*L*d*d*np.eye(len(A))-(1-d)**2*(L*np.eye(len(A))-A)
        assert np.linalg.eigvalsh(gap).min()>-1e-11
        v=eigh(A)[1][:,-1]
        assert -2*L*d*d-1e-11<=v@U@v<=1e-11
# All integer packets [-3,3]^4, explicit finite sign collision at weight 1e-4.
# Enumerate the actual cost ratios instead of using the deliberately loose proof bound.
E,V=eigh(np.diag(np.ones(3),1)+np.diag(np.ones(3),-1))
u=np.array(list(product(range(-3,4),repeat=4)))
weights=(u@V)**2
loss=weights[:,:2]@(-E[:2])
improve=weights[:,-1]*E[-1]
assert np.all(loss[improve>1e-12]>1e-4*improve[improve>1e-12])
print('n=4, 2401 packets: stationary hole weight 0.0001 passes every insertion and removal')
print('PASS')
