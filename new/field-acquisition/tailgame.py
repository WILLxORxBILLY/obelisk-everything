"""Full pivot disclosure, rank-one repair of an independent final suffix."""
from ordered import *
from pattern import specification
from functools import lru_cache
from bridge import OLD

@lru_cache(8192)
def determinant(A):
    return int(rank(A)==len(A))

@lru_cache(8192)
def cofactors(M):
    # Row i of the cofactor matrix is the determinant differential
    # for perturbations of that row.
    det=determinant(M)
    n=len(M)
    return tuple(pack(det^determinant(M[:i]+(a^e,)+M[i+1:]) for e in eye(n))
                 for i,a in enumerate(M))

@lru_cache(128)
def inverse_table(D):
    table=[0]
    for a in D:table+=[v^a for v in table]
    inv=[0]*len(table)
    for j,a in enumerate(table):inv[a]=j
    return inv

def suffix(M,D,b,slack=1):
    """Rows D are a basis of the remaining transition differences."""
    n=len(M)
    assert len(D)==rank(D)==n
    I=eye(n)
    Tinv=inverse_table(tuple(D))
    H=tuple(Tinv[r] for r in plus(M,I))
    trail=[tuple(u^row(h>>i,D[i:]) for h,u in zip(H,I)) for i in range(n+1)]
    if all(determinant(F) for F in trail):return (0,0,0)
    if not slack or any(rank(F)<n-1 for F in trail):return None
    coeffs=[cofactors(F) for F in trail[1:-1]]
    rhs=[1^determinant(F) for F in trail[1:-1]]
    for w in range(1,1<<n):
        if dot(w,b):continue
        alpha=[col(D,row(w,C)) for C in coeffs]
        if any(h and not a for h,a in zip(rhs,alpha)):continue
        for j in range(n):
            equations=[a&((1<<i)-1 if i<=j else ~((1<<i)-1)) for i,a in enumerate(alpha,1)]
            f=solve(equations,rhs)
            if f is not None:return w,j,f
    return None

def targets(M,D,solution):
    w,j,f=solution
    n=len(D)
    I=eye(n)
    Tinv=inverse_table(tuple(D))
    H=tuple(Tinv[r] for r in plus(M,I))
    T=[M]
    for i in range(n):
        v=col(H,1<<i)^w*((f>>i)&1)
        M=plus(M,outer(v,D[i],n))
        if i==j:M=plus(M,outer(w,row(f,D),n))
        T.append(M)
        assert rank(M)==n
    assert M==I
    return T

def pivots(b):
    sp=specification([b,*OLD])
    return sp['A'],sp['known']

def extend(d):
    # A new announced generator is the fresh pivot bit plus any earlier bits.
    for a in range(1<<(d-1),1<<d):yield a

def search(b,slack=1):
    S,F=pivots(b)
    selected={}
    visits=[0]*7
    def go(i,K,M):
        visits[i]+=1
        if i==5:
            A=[row(x,K) for x in S]
            D=tuple(edge(A)[5:])
            c=suffix(M,D,1,slack)
            if c is not None:
                selected[i,K,M]=c
                return True
            return False
        d=row(S[i]^S[i+1],K)
        for v in range(1,1<<len(K),2):
            G=plus(M,outer(v,d,6))
            if not determinant(G):continue
            if all(go(i+1,L,G) for L in lifts(i+1,K)):
                selected[i,K,M]=v
                return True
        return False
    def lifts(i,K):
        if len(K)==F[i]:yield K
        else:
            for a in extend(F[i]):yield K+(a,)
    ok=all(go(0,L,eye(6)) for L in lifts(0,(1,)))
    return ok,visits,selected

def labels(index):
    # Digits for abstract generators 2..6, in order of disclosure.
    return (1,)+tuple((1<<j)|((index>>(j*(j-1)//2))% (1<<j)) for j in range(1,6))

def build(b):
    from pathlib import Path
    S,F=pivots(b)
    ok,visits,selected=search(b,int(b==2))
    assert ok
    buf=bytearray()
    repairs=0
    for index in range(1<<15):
        K=labels(index)
        M=eye(6)
        for i in range(5):
            v=selected[i,K[:F[i]],M]
            buf.append(v)
            M=plus(M,outer(v,row(S[i]^S[i+1],K),6))
        w,j,f=selected[5,K,M]
        buf.extend([w,j,f])
        repairs+=bool(w)
    Path('policy'+str(b)+'.bin').write_bytes(buf)
    return dict(sensor=b,reached=visits,records=len(buf)//8,repair_records=repairs,bytes=len(buf))

if __name__=='__main__':print(json.dumps([build(b) for b in (2,63)],indent=2))
