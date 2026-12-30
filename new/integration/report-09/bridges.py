"""Exact controls for observable rows, calendars, signed residuals, and reusable toggles."""
import hashlib,json,sys
from itertools import product,combinations
from collections import Counter
from fractions import Fraction as Q
from pathlib import Path
from sympy import eye,Matrix,diag,I,sqrt,simplify
from independent import test,load
from fibres import save

def apply(x,word):
    for a in word:
        if not test(x,a):return 0
        x^=a
    return x
def effect(w,N=4):
    return tuple(apply(x,w) for x in range(1,1<<N))
def clash(a,b,N):
    while effect(a,N)==effect(b,N):
        if not a or not b or a[-1]!=b[-1]:return False
        a,b=a[:-1],b[:-1]
    return True
def small(w,N):
    X=[h for h in product(range(1,2**N),repeat=len(w)) if effect(h,N)==effect(w,N)]
    edges=[[j,i] for j,i in combinations(range(len(X)),2) if clash(X[j],X[i],N)]
    return dict(words=X,edges=edges,prior=[effect(h[:-1],N) for h in X],map=effect(w,N))
mini=small((1,1,1,2),2)
assert mini['edges']==[[0,1],[0,4]]
triple=small((1,1,4),4)
assert len(triple['words'])==3
assert all(sum(test(x,8) for x in w)==1 for w in triple['words'])
assert len(small((2,1,3),2)['words'])==2
def clique(Z,n):
    if not Z:return 0
    # independent recursion: only equal terminal tags can block a conflict
    tags={}
    for w in Z:tags.setdefault(effect(w,n),[]).append(w)
    s=0
    for walks in tags.values():
        if len(walks)==1:s+=1;continue
        parts={}
        for w in walks:
            if w:parts.setdefault(w[-1],[]).append(w[:-1])
        s+=max([1]+[clique(C,n) for C in parts.values()])
    return s
for t in range(1,8):
    all_words=[w for j in range(t+1) for w in product(range(1,4),repeat=j) if any(effect(w,2))]
    data=load(2)['layers'][t-1]
    assert clique(all_words,2)==data['width']
    assert sum(clique([w for w in all_words if len(w)==i],2) for i in range(t+1))==data['dated']
print('Two- and three-case obstructions, 5-spelling graph and 14 exact conflict recursions')

A=(2,1,3);B=(6,12,10);C=(7,8,15)
header=A+B
loops=[A+C,B+C]
assert effect(header)==(1,)+(0,)*14
def stream(bits):return header+sum((loops[b] for b in bits),())
for b in product(range(2),repeat=8):
    w=stream(b)
    assert not any(u==v for u,v in zip(w,w[1:]))
    assert effect(w)==effect(header)
# Involutive decompilation of a 3-bit mirrored parser controlling eight
# permutations on five points. Act on arbitrary parser data for the inverse test.
def data_step(i,m,x,rev):
    t,v,r=m
    if rev:t=(t-1)%6
    if rev and t==2:r=((r-v)*3)%5
    v^=i<<(t if t<3 else 5-t)
    if not rev and t==2:r=(2*r+v)%5
    return (t if rev else (t+1)%6,v,r)
def move(letter,state):
    mode,m=state
    if letter in (2,6):return (1-mode,data_step(int(letter==6),m,None,mode))
    if letter==7:return 1-mode,m
    return state
def replay(w,s):
    for a in w:s=move(a,s)
    return s
for a,mode,t,v,r in product(range(1,16),range(2),range(6),range(8),range(5)):
    s=mode,(t,v,r)
    assert move(a,move(a,s))==s
for v,r in product(range(8),range(5)):
    digits=[v>>j&1 for j in range(3)]
    s=replay(header[::-1],(0,(0,0,r)))
    assert replay(stream(digits+digits[::-1]),s)==(0,(0,0,(2*r+v)%5))
print('256 equal-effect continuations, 7200 actor involution checks, 40 compiled mirror inputs')

X=Matrix([[0,1],[1,0]]);Z=diag(1,-1);Y=I*X*Z
obs=(X+Z)/sqrt(2)
def zero(A):return all(simplify(u)==0 for u in A)
assert zero(obs*obs-eye(2))
for s,t in product(range(2),repeat=2):
    U=[eye(2),Z,X,Y][s+2*t]
    assert zero(U.H*U-eye(2))
    for R,b in [(X,s),(Z,t)]:
        transformed=U*R*U.H
        assert zero(transformed-(-1)**b*R)
        assert simplify((obs*(eye(2)+transformed)/2).trace()-(-1)**b/sqrt(2))==0
# The 4-state, k=3 shared-subspace example is real.
V=Matrix([[1,1,1],[1,1,-1],[1,-1,1],[1,-1,-1]])/2
assert V.T*V==eye(3)
O=Matrix.vstack(Matrix.hstack(0*eye(3),V.T),Matrix.hstack(V,0*eye(4)))
assert zero(O**3-O)
for i,b in product(range(4),range(2)):
    z=eye(4)[:,i]
    psi=Matrix.vstack(2*V.T*z/sqrt(3),(-1)**b*z)/sqrt(2)
    assert zero(psi.T*psi-eye(1))
    assert simplify((psi.T*O*psi)[0]-(-1)**b*sqrt(3)/2)==0
print('Exact Pauli sign actions and 7-dimensional four-toggle implementation')

# Walsh and successive-fork Gram controls for all small rational cell laws.
for n in range(2,10):
    q=1<<(n-1).bit_length()
    for weights in ([1]*n,list(range(1,n+1))):
        p=Matrix(weights)/sum(weights)
        P=Matrix.ones(n,1)*p.T
        W=diag(*list(p))
        assert P.T*W==W*P and P*P==P
        H=Matrix(n,q,lambda i,j:(-1)**((int(i)&int(j)).bit_count()))
        A0=(eye(n)-P)*H
        assert A0.rank()==n-1 and (A0.T*W*A0).trace()/q==1-p.dot(p)
        L=[]
        for j in range(n-1):
            cell=sum(p[j:,0])
            m=(2*p[j]-cell)/cell
            T=diag(*[1 if i<=j else -1 for i in range(n)])
            assert P*T*T*P-(P*T*P)**2==P*T*(eye(n)-P)*T*P
            L.append(Matrix([0 if i<j else (1 if i==j else -1)-m for i in range(n)]))
            assert (L[-1].T*W*L[-1])[0]==cell*(1-m*m)
        F=Matrix.hstack(*L);gram=F.T*W*F
        assert gram.is_diagonal() and gram.rank()==n-1
raw=Path('certificates/cycle23.txt').read_bytes()
assert hashlib.sha1(b'blob 513\0'+raw).hexdigest()=='e15e4c0c520cac5916c922adaf893b04ef2501df'
bits=raw.decode().strip()
assert len(bits)==512 and len({(bits*2)[j:j+9] for j in range(512)})==512
trace=int(bits,2)
piv={}
for j in range(512):
    x=int((bits*2)[j:j+512],2)
    while x:
        i=x.bit_length()
        if i in piv:x^=piv[i]
        else:piv[i]=x;break
assert len(piv)==265
assert all(sum(int(bits[(i+j)%512]) for j in [0,1,8,9,256,257,264,265])%2==0 for i in range(512))
assert 142^134^158^150==0 and 0^0^0^1==1
print('16 Walsh/defect and fork Gram panels, peer orbit 512 distinct windows, binary span 265')
save('bridges',dict(mini=mini,triple=triple,header=header,loops=loops,cycle=bits))
