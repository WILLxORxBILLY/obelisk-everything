"""Nine-strand exact verifier. Z[zeta_5], scaled path coordinates, matrix order."""
from itertools import product
from functools import reduce
from replay import I,Z,a,q,z,phi,add,sub,mul,bar,inv,positive,real,norm,val,mat,labels

paths=[(0,*p,0) for p in product((0,1),repeat=8)
       if all(i or j for i,j in zip((0,*p),(*p,0)))]
n=len(paths)
assert n==21
def clean(D): return {k:v for k,v in D.items() if v!=Z}
def plus(A,B):
    D=A.copy()
    for k,v in B.items(): D[k]=add(D.get(k,Z),v)
    return clean(D)
def scale(x,A): return clean({k:mul(x,v) for k,v in A.items()})
def minus(A,B):return plus(A,scale(sub(Z,I),B))
def mm(A,B):
    D={}
    rows={}
    for (j,k),v in B.items():rows.setdefault(j,[]).append((k,v))
    for (i,j),u in A.items():
        for k,v in rows.get(j,[]):D[i,k]=add(D.get((i,k),Z),mul(u,v))
    return clean(D)
def trace(A):return reduce(add,(v for (i,j),v in A.items() if i==j),Z)
def multiply(*factors):return reduce(mm,factors,E)
def proj_rank(A):
    assert mm(A,A)==A
    r=trace(A)
    assert r[1:]==(0,0,0) and r[0]>=0
    return r[0]
E={(j,j):I for j in range(n)}
def comp(A): return minus(E,A)
def comm(A,B):return mm(A,B)==mm(B,A)
def vacuum(j):
    M={}
    for i,x in enumerate(paths):
        if x[j-1]!=x[j+1]:continue
        if not x[j-1]:M[i,i]=I
        else:
            other=paths.index((*x[:j],1-x[j],*x[j+1:]))
            M[i,i]=M[other,i]=a if x[j] else mul(a,a)
    return M
P={i:vacuum(i) for i in range(1,9)}
G={s*i:plus(E,scale(sub(q if s==1 else bar(q),I),P[i])) for s in (-1,1) for i in P}
def word(w):return multiply(*(G[j] for j in w))
def pull(w,P):return multiply(word(inv(w)),P,word(w))
def triple(i):
    # The two pair-vacuum channels span the total-tau sector, with overlap^2 = a^2.
    A,B=P[i],P[i+1]
    return comp(scale(phi,minus(plus(A,B),plus(mm(A,B),mm(B,A)))))
Q={i:triple(i) for i in range(1,8)}
def conj_by(w,Ps):
    B,C=word(w),word(inv(w))
    return [multiply(C,P,B) for P in Ps]
def sector(Ps,bits):
    return multiply(*(comp(M) if b else M for M,b in zip(Ps,bits)))

# In row order (11 22 33 | 456) lift a braid on six active labels.
def cable(six):
    groups=[[0,1],[2,3],[4,5],[6],[7],[8]]
    letters=[]
    for g in reversed(six):
        j=abs(g)-1
        start=sum(map(len,groups[:j]))
        l,r=map(len,groups[j:j+2])
        for t in range(r):
            for s in range(l,0,-1):
                letters.append((1 if g>0 else -1)*(start+t+s))
        groups[j],groups[j+1]=groups[j+1],groups[j]
    assert list(map(len,groups))==[2,1,2,1,2,1]
    return tuple(reversed(letters))
def perm(w):
    p=list(range(9))
    for i in reversed(w):
        j=abs(i)
        p[j-1],p[j]=p[j],p[j-1]
    return p

def measure(b, *,row=(),cell=()):
    U=conj_by(cell,[P[1],P[3],P[5]])
    R=pull(row,Q[7])
    D=conj_by(b,[Q[1],Q[4],Q[7]])
    canon=conj_by(b,[P[1],P[4],P[7]])
    ok=all(comm(x,y) for x in U for y in [R,*D])
    if not ok:return False,U==canon,None
    L=mm(sector(U,(1,1,1)),R)
    assert proj_rank(L)==1
    probs=[]
    for bits in [(0,0,0),(0,1,1),(1,1,0),(1,0,1),(1,1,1)]:
        T=sector(D,bits)
        assert proj_rank(mm(sector(U,(1,1,1)),T))==1
        probs.append(trace(mm(L,T)))
    assert reduce(add,probs)==I
    return True,U==canon,probs

if __name__=='__main__':
    for i in P:
        assert proj_rank(P[i])==8 and word((i,-i))==E and word((i,)*10)==E
        for j in P:
            if abs(i-j)==1:assert word((i,j,i))==word((j,i,j))
            elif i!=j:assert comm(G[i],G[j])
    for i in Q:
        assert proj_rank(Q[i])==5
        assert word((i,i+1)*3)==plus(Q[i],scale(mul(z,z),comp(Q[i])))
    for i,j in [(1,3),(7,6)]:assert Q[i]=={(h,h):I for h,p in enumerate(paths) if not p[j]}
    U=[P[1],P[3],P[5]]
    ranks=[proj_rank(sector(U,t)) for t in product(range(2),repeat=3)]
    assert ranks==[1,2,2,3,2,3,3,5]
    print('B9 relations, 7 triple twists, active ranks:',ranks)
    shuffle=(4,2,3)
    W=cable(shuffle)
    print('Row to column word:',W,'permutation:',[i+1 for i in perm(W)])
    for w in (shuffle,shuffle+(3,3),shuffle+(3,-2,3,3,2,-3),
              (2,2,4,4)+shuffle+(3,3,-2,-2,3,3)):
        b=cable(w)
        ok,end,r=measure(b)
        assert ok and end and tuple(r)==labels(mat(w)[0])
        assert all(map(positive,r)) and [sum(x)%5 for x in r]==[3,1,1,1,0]
        assert norm(r[-1])%5==0
        print('Physical letters, p in (1,phi), valuation of p:',len(b),real(r[-1]),val(r[-1]))
    # Postcompose by a pure word inside column one. Leaves all triple tests
    # unchanged but rotates the endpoint charge projection. Breaking inclusion
    # instead by an input-side upper/lower winding gives the negative control.
    local=(2,2)+W
    bad=W+(6,6)
    assert perm(local)==perm(W)==perm(bad)
    ok,end,r=measure(local)
    assert ok and not end and r==measure(W)[2]
    assert not measure(bad)[0]
    assert not measure(W,row=(6,6),cell=(6,6))[0]
    print('Same permutation controls: internal pair transport fails with inclusion, cross-cut winding loses inclusion.')
    print('Column weights (1,phi):',list(map(real,r)))
