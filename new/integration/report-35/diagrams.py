"""Third moments. Integer arithmetic only. Diagram slots in order A,B,E,Q."""
from itertools import combinations, permutations, product
from functools import lru_cache
from math import gcd
import numpy as np

def pairs(t):
    if not t:
        yield ()
        return
    for j in range(1,len(t)):
        for w in pairs(t[1:j]+t[j+1:]):
            yield ((t[0],t[j]),)+w

def mp(p):return tuple(sorted(tuple(sorted(v)) for v in p))
def perm(s):return mp((i,3+j) for i,j in enumerate(s))
def rel(p,a):return mp((a[i],a[j])for i,j in p)
def flip(p,i):return rel(p,tuple(j+3 if j==i else j-3 if j==i+3 else j for j in range(6)))
def con(p,i,j):
    # Insert the normalized trace. First component counts the closed loop.
    u=dict(p);u.update({b:a for a,b in p})
    a,b=u[i],u[j]
    if a==j:return 1,p
    return 0,mp([(k,h)for k,h in p if k not in (i,j)and h not in(i,j)]+[(i,j),(a,b)])

S=list(permutations(range(3)))
O=list(pairs(tuple(range(6))))
U=list(map(perm,S))
I=U[0]
whole=list(product(O,O,U,U))
@lru_cache(None)
def canonical(z):
    vals=[]
    for g in S:
        h=tuple(3+j for j in g)
        for f in (g+h,h+g):
            a,b,c=[rel(p,f)for p in z]
            vals.append((min(a,b),max(a,b),c))
    return min(vals)

keys={}
idx={}
for z in whole:
    f=tuple(j-3 for i,j in z[-1])+(3,4,5)
    key=canonical(tuple(rel(p,f)for p in z[:3]))
    idx[z]=keys.setdefault(key,len(keys))
labels=np.array(list(idx.values())).reshape(15,15,6,6)
unit=idx[I,I,I,I]
assert len(keys)==112 and unit==81

def equations(fixed=0):
    # Columns index symmetrized contractions, rows are homogeneous equations.
    rr=set()
    for a,b,e in keys:
        for i in range(3):
            j=i+3
            ca,aa=con(a,i,j);cb,bb=con(b,i,j)
            w=16**(2-ca-cb)
            row=np.zeros(112,dtype=np.int64)
            if (i,j)in e:
                row[idx[a,b,e,I]]+=w
                row[idx[aa,bb,e,I]]-=1
            else:
                for x,y in product([a,flip(a,i)],[b,flip(b,i)]):
                    row[idx[x,y,e,I]]+=w
                row[idx[aa,bb,e,I]]-=4
            if row.any():rr.add(tuple(row))
            if fixed:
                # Optional extra equation tau=I/r, even for a formal table.
                ce,ee=con(e,i,j)
                row=np.zeros(112,dtype=np.int64)
                row[idx[aa,bb,e,I]]+=fixed**(1-ce)
                row[idx[aa,bb,ee,I]]-=1
                if row.any():rr.add(tuple(row))
    return np.array(sorted(rr))
R=equations()
assert R.shape==(136,112)

@lru_cache(None)
def mats(d,real,bar):
    # Each output is a positive matrix-unit family up to change of basis
    # and a common positive scale. bar means transpose the first copy.
    g=S if real or not bar else [p for p in S if p[0]==0]
    tr=[s for s in combinations(range(3),2) if real or (bar and 0 in s)]
    basis=O if real else U
    def vec(p):
        if bar:p=flip(p,0)
        z=np.zeros(len(basis),dtype=np.int64)
        z[basis.index(p)]=1
        return z
    if tr:
        def link(a,b):
            return mp([a,tuple(v+3 for v in b)]+[(x,y+3)for x in range(3)if x not in a for y in range(3)if y not in b])
        C=np.array([[vec(link(a,b)) for b in tr]for a in tr])
        den=(d-1)*(d-1+len(tr))
        W=(d-1+len(tr))*np.eye(len(tr),dtype=np.int64)-1
    def adj(s):
        v=vec(perm(s))
        if tr:
            t=[tr.index(tuple(sorted(s[k]for k in a)))for a in tr]
            v=v*den-np.einsum('ij,ijl->l',W,C[:,t])
        return v
    H=np.array([adj(s)for s in g])
    sign=np.array([(-1)**sum(x>y for x,y in combinations(p,2)) for p in g])
    out={'p':np.sum(H,0)[None,None,:],
         'm':np.sum(sign[:,None]*H,0)[None,None,:]}
    if len(g)==6:
        h=np.array([[1,1],[-1,1],[0,-2]])
        P=np.array([np.eye(3,dtype=np.int64)[list(s)]for s in g])
        out['s']=np.einsum('xab,xl->abl',h.T@P@h,H)
    if tr:out['c']=C
    return out

def factors(q,r,bar):
    return [mats(d,i<2,bar)for i,d in enumerate((16,16,r,q))]

def cut(q,r,name,v):
    # Sum the ordered tensor products against vv^t. Python arbitrary integers.
    F=factors(q,r,name[0]=='w')
    t=np.outer(np.array(v,dtype=object),np.array(v,dtype=object))
    sizes=[len(f[a])for f,a in zip(F,name[1:])]
    t=t.reshape(sizes+sizes).transpose((0,4,1,5,2,6,3,7))
    for f,a in zip(F,name[1:]):
        t=np.tensordot(t,f[a].astype(object),axes=([0,1],[0,1]))
    c=np.zeros(112,dtype=object)
    np.add.at(c,labels.ravel(),t.ravel())
    return c

def blocks(q,r,z):
    for bar in (False,True):
        F=factors(q,r,bar)
        t=np.asarray(z,dtype=object)[labels]
        spans=[]
        for f in F:
            j=0;chunks={}
            for a,m in f.items():
                chunks[a]=slice(j,j+len(m)**2)
                j+=len(m)**2
            spans.append(chunks)
            rows=np.concatenate([m.reshape(len(m)**2,-1)for m in f.values()]).astype(object)
            t=np.tensordot(t,rows,axes=([0],[1]))
        for words in product(*F):
            L=[len(f[a]) for f,a in zip(F,words)]
            s=tuple(f[a]for f,a in zip(spans,words))
            v=t[s].reshape([x for l in L for x in (l,l)]).transpose((0,2,4,6,1,3,5,7))
            n=int(np.prod(L))
            yield ('w'if bar else 's')+''.join(words),v.reshape(n,n)

def psd(X):
    # Exact fraction-free Schur complements. Stop at the first negative pivot.
    assert np.array_equal(X,X.T)
    rank=0
    while len(X):
        if np.any(X.diagonal()<0):return -1
        a=np.nonzero(X.diagonal()>0)[0]
        if len(a)<len(X) and X[X.diagonal()==0].any():return -1
        if not len(a):return rank
        rank+=1
        i=a[0];a=a[1:]
        if not len(a):return rank
        Y=X[np.ix_(a,a)]*X[i,i]-np.outer(X[a,i],X[i,a])
        X=Y//(gcd(*Y.flat) or 1)
    return rank
