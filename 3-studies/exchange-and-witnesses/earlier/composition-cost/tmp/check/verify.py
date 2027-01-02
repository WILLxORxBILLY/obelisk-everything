"""Independent finite checks for the short-word result. Python 3.9+, NumPy."""
from itertools import product, combinations, combinations_with_replacement
from functools import reduce
from operator import xor
from math import sqrt
import numpy as np
def span(c):
    s={0}
    for z in c:s|={x^z for x in s}
    return s
def select(c,t):
    return [a for i,a in enumerate(c) if (t>>i)&1]
def rank(c):
    base={}
    for x in c:
        while x:
            k=x.bit_length()
            if k not in base:
                base[k]=x
                break
            x^=base[k]
    return len(base)
def words(c):
    h={0:0}
    for z in c:
        for x,d in list(h.items()):
            h[x^z]=min(h.get(x^z,999),d+1)
    return h
def partition(c,v):
    def excess(t):
        a=select(c,t)
        return len(a)-2*(rank(a+[v])-1)
    t=max(range(1<<len(c)),key=excess)
    rem=select(c,~t); peel=select(c,t)
    W=span(peel)
    assert v not in W
    both=W|{u^v for u in W}
    for a in range(1<<len(rem)):
        L,R=select(rem,a),select(rem,~a)
        if all(len(span(k))==1<<len(k) and span(k)&both=={0} for k in [L,R]):
            hit=[(x,y) for x in span(L) for y in span(R) if x^y in both]
            assert len(hit)==len({x for x,y in hit})==len({y for x,y in hit})
            return len(peel)
    raise AssertionError((c,v))
count=peeled=0
for k in range(1,7):
    for c in combinations_with_replacement(range(1,16),k):
        for v,d in words(c).items():
            if k+2<=2*d:
                count+=1
                peeled+=int(partition(c,v)>0)
print('Exact short multiset and reachable target checks in F2^4:',count,'with nonempty peel:',peeled)
# Exhaust all signed quarter turns on a chain, working in the real
# orthonormal operator basis G_1^b1 ... G_w^bw with G_j=iP_j.
def pulse(v,g):
    mask=1<<(abs(g)-1)
    u=list(v)
    for k,a in enumerate(v):
        u[k^mask]+=a*(-1 if bool(k&mask)^bool(k&(mask//2))^(g<0) else 1)
    return u
for w in range(1,5):
    axes=tuple(range(1,w+1))
    v0=[1]+[0]*(2**w-1)
    depth=2*w-2
    states={tuple(v0)}
    for k in range(1,depth+1):
        states={tuple(pulse(v,g)) for v in states for g in axes+tuple(-i for i in axes)}
        assert max((abs(v[0])+abs(v[-1]))**2 for v in states)<=2**k
    v=v0
    route=axes[::-1]+tuple(-i for i in axes[1:])
    for k,g in enumerate(route,1):
        v=pulse(v,g)
        if w==3:
            print('Three axes, step',k,'nonzero coefficients',sum(x!=0 for x in v),
                  'fidelity',(v[0]+v[-1])**2/2**(k+1))
    assert v[0]==v[-1]==2**(w-1) and all(x==0 for x in v[1:-1])
    print('Chain',w,'signed states at depth',depth,len(states),'exact threshold',len(route))
# Test arbitrary angle words with noncommuting, interleaved ancilla controls.
rng=np.random.default_rng(20261212)
I=np.eye(2,dtype=complex)
P=[I,np.array([[0,1],[1,0]]),np.diag([1,-1]),np.array([[0,-1j],[1j,0]])]
def pauli(x):return np.kron(P[x//4],P[x%4])
def randomU():
    z=rng.normal(size=(2,2))+1j*rng.normal(size=(2,2))
    return np.linalg.qr(z)[0]
def trial(c,v):
    U=np.eye(8,dtype=complex)
    for g in c:
        R=randomU(); H=R@P[2]@R.conj().T
        theta=rng.uniform(-np.pi,np.pi)
        U=(np.cos(theta)*np.eye(8)+1j*np.sin(theta)*np.kron(pauli(g),H))@np.kron(np.eye(4),randomU())@U
    def coeff(s):
        A=np.kron(pauli(s),I)@U
        return np.trace(A.reshape((4,2,4,2)),axis1=0,axis2=2)/4
    A,B=coeff(0),coeff(v)
    assert np.linalg.norm(A,ord=2)+np.linalg.norm(B,ord=2)<=1+1e-11
    assert np.linalg.norm(A-1j*B,ord=2)**2/2<=.5+1e-11
done=0
while done<1000:
    k=int(rng.integers(2,7))
    c=list(map(int,rng.integers(1,16,size=k)))
    vs=[v for v,d in words(c).items() if k+2<=2*d]
    if not vs:continue
    trial(c,int(rng.choice(vs)))
    done+=1
print('Non-Clifford ancilla-assisted numerical trials:',done)
# Hub construction. Each base-4 digit represents an X,Z pair.
def B(a,b):
    return sum(((a>>(2*j))&1)*((b>>(2*j+1))&1)+
               ((b>>(2*j))&1)*((a>>(2*j+1))&1) for j in range(6))%2
def build(n,L,v):
    blocks=[(4**min(L,n-i)-1)<<(2*i) for i in range(1,n,L)]
    pieces=[v&m for m in blocks if v&m]
    if not pieces:return [v]
    hub=v&3; extra=[]
    if not hub:
        hub=1
        bit=pieces[0]&(-pieces[0])
        r=1<<((bit.bit_length()-1)^1)
        pieces[0]^=r
        extra=[r|hub]
    out=[]
    for p in reversed(pieces[1:]):
        prev=1 if hub!=1 else 2
        out.append((prev^hub)|p)
        hub=prev
    word=[hub|pieces[0]]+out[::-1]+extra
    assert all(any(x&~(m|3)==0 for m in blocks) for x in word)
    x=word[0]
    for y in word[1:]:
        assert B(x,y)
        x^=y
    assert x==v and len(word)<=1+len(blocks)
    return word
for n in range(2,7):
    for L in range(1,n):
        for v in range(1,4**n):build(n,L,v)
print('All hub targets through 6 qubits and all nonempty block sizes passed.')

