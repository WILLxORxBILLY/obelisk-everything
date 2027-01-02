from pathlib import Path
import sys
sys.path.insert(0,str(Path('../charged').resolve()))
from bank import *
from functools import reduce
from operator import xor
from flint import fmpz_mat,nmod_mat
from fractions import Fraction as R
assert __debug__
A=np.array([[B(i,j) for j in M] for i in M])
N=np.zeros((256,256),dtype=int)
N[np.ix_(M,M)]=A
assert (A@A==32*np.eye(120,dtype=int)+4*A+24).all()
def L(x):
    y=np.zeros(256,dtype=int)
    y[M]=x
    return A*y[np.bitwise_xor.outer(M,M)]
def Q(x):return L(x)@x
ones=np.ones(120,dtype=int)
H=np.array([[(-1)**par(mask(i)&k)*B(i,d) for i in M] for k in range(32)])
assert np.array_equal(H@H.T,64*np.eye(32,dtype=int))
e=np.eye(120,dtype=int)
def partner(k):
    v=reduce(xor,[x for j,x in enumerate(X) if (k>>j)&1])
    u=e[M.index(v)]-e[M.index(v^d)] if q(v) else 0*ones
    assert q(v)==int(k.bit_count() in (1,2,5))
    assert (A@H[k]==-4*(-1)**q(v)*H[k]-32*u).all()
    if q(v):assert (A@u==-H[k]).all()
    return u
for k in range(1,32):partner(k)
print('31 exact Walsh modes: 16 mix with a silent contrast, 15 pure fast')
def rank(Rows):
    return fmpz_mat(Rows.tolist()).rank()
def rm(Rows):
    return nmod_mat(Rows.tolist(),1000003).rank()
from flint import nmod_poly
Y=(H[:16]+H[31:15:-1])//2
panels=[('slope',H[:7],np.array([47,-90,-90,-15,-90,-15,-15]),[7,99,120]),
        ('D price',Y,np.array([13]+[-225]*15),[16,91,120])]
p=1000003
def score(x,K,w):
    y=K@x
    return sum(int(a)**2*int(b) for a,b in zip(y,w))
def poly(x,r,b,mod):
    if mod is None:
        y=x.copy()
        for j in range(r):y=Q(y)+b*x
        return y
    y=x%mod;J=e
    for j in range(r):
        J=(2*L(y)@J+b*e)%mod
        y=(Q(y)+b*x)%mod
    return y,J
# Every intermediate matrix multiplication is integral. For p<2^20,
# 240*(p-1)^2<2^48, reduce partial products before larger coefficients.
def grad(x,K,w,r,b):
    y,J=poly(x,r,b,p)
    return ((K@y%p*w)%p @ (K@J%p))%p
def irreducible(K,w,r,b,second=None):
    deg=2<<r
    # specializations along positive lines, polynomial interpolation mod a small prime
    from sympy import primerange
    for mod in ((101,) if second is None else primerange(103,1000)):
        for i in (range(1,40) if second is None else [second]):
            a=1+(np.arange(120)+i)**3%101
            h=1+((np.arange(120)+7*i)**2%97)
            V=nmod_poly([0],mod)
            for j in range(deg+1):
                u=nmod_poly([score(poly(a+j*h,r,b,mod)[0],K,w)%mod],mod)
                for k in range(deg+1):
                    if k!=j:u*=nmod_poly([-k,1],mod)*pow(j-k,-1,mod)
                V+=u
            if second is not None:
                if V.degree()==deg and sorted((m.degree(),a) for m,a in V.factor()[1])==[(1,1),(deg-1,1)]:
                    return mod,i,list(map(int,V))
                continue
            if V.degree()==deg and V.factor()[1]==[(V*pow(int(V[deg]),-1,mod),1)]:
                return mod,i,list(map(int,V))
    raise ValueError('missing irreducible restriction')
samples=[ones+((np.arange(120)+7+i*13)**(2+i%3)%101) for i in range(150)]
z=ones+256*sum(e[M.index(i)] for i in [32,71,103])
for tag,K,w,target in panels:
    for r in range(3):
        if r==0:assert rank(K)==target[0]
        if r==1:assert rank(np.vstack([K]+[L(h) for h in K]))==target[1]
        for b in range(min(r+1,2)):
            assert score(poly(ones,r,b,None),K,w)>0 and score(poly(z,r,b,None),K,w)<0
            U=np.array([grad(x,K,w,r,b) for x in samples])
            assert rm(U)==target[r]
            line=irreducible(K,w,r,b)
            print(tag,'rounds',r,'carry',b,'rank',target[r],'irreducible',line,'cycle',irreducible(K,w,r,b,line[1]) if r else 'rank test')
print('One round exact ranks incl all labels',rank(np.vstack([H]+[L(h) for h in H])))
for b in [0,1]:
    for i in [1,104]:
        x=ones+168*e[M.index(i)]
        y=poly(x,1,b,None)
        assert np.array_equal(H@x,H@ones)
        print('carry',b,'extra',i,'first sign',R(int(H[1]@y),int(H[0]@y)),'slope and price tests',*[int(score(y,K,w)>0) for _,K,w,_ in panels])
from flint import nmod_mat as nm
def inv(A):return np.array((nm(A.tolist(),p).inv()).tolist(),dtype=np.int64)
def series(X,r,b):
    V=X
    J=[e]+[0*e]*(len(X)-1)
    for n in range(r):
        J=[(2*sum(L(V[i])@J[k-i] for i in range(k+1))+int(not k)*b*e)%p for k in range(len(X))]
        V=[(sum(L(V[i])@V[k-i] for i in range(k+1))+b*X[k])%p for k in range(len(X))]
    return [Y[1:]@x%p for x in V],[Y[1:]@j%p for j in J]
for r,b in [(1,0),(1,1),(2,0),(2,1)]:
    T=series([ones],r,b)[1][0]
    G=T.T@inv(T@T.T%p)%p
    rows=[[T],[],[]]
    for x in samples[:11]:
        R=[ones]
        for k in range(1,3):
            R.append(x if k==1 else 0*ones)
            u=series(R,r,b)[0][-1]
            R[k]=(R[k]-G@u)%p
            f,j=series(R,r,b)
            assert not np.any(f)
            rows[k].append(j[-1])
    counts=[rm(np.vstack(sum(rows[:i],[])))for i in range(1,4)]
    assert counts==([15,88,89] if r==1 else [15,104,120])
    print('equality test at 7/172, rounds',r,'carry',b,'successive jet ranks',counts)
assert rank(np.vstack([Y[1:]]+[L(h) for h in Y[1:]]))==89
