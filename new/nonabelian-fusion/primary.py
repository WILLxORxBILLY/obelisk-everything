"""Yang-Lee primary blocks. Exact rational coefficients in an OPE-normalized comb."""
from itertools import combinations, product
from functools import cache
from sympy import Matrix, Rational as R, binomial, factorial, rf, zeros
h,c=R(-1,5),R(-22,5)

def pbw(k,top):
    if not k: yield ()
    for i in range(min(k,top),0,-1):
        for xs in pbw(k-i,i): yield (i,)+xs

@cache
def act(r,i,W):
    # L_i on ket W with highest weight r
    if i<0: return (((-i,)+W,R(1)),)
    if i==0: return ((W,r+sum(W)),)
    if not W or i>sum(W): return ()
    j,W=W[0],W[1:]
    a=[((j,)+u,b) for u,b in act(r,i,W)]
    a.extend((u,(i+j)*b) for u,b in act(r,i-j,W))
    if i==j: a.append((W,c*(i**3-i)/12))
    return tuple(a)

@cache
def gram(r,B,A):
    if not B: return R(int(not A))
    return sum(b*gram(r,B[1:],u) for u,b in act(r,B[0],A))

@cache
def vertex(l,r,B,A):
    if not B:
        if not A: return R(1)
        return (r+sum(A[1:])-l+A[0]*h)*vertex(l,r,(),A[1:])
    i,B=B[0],B[1:]
    return ((l+sum(B)-r-sum(A)+i*h)*vertex(l,r,B,A)
            +sum(b*vertex(l,r,B,u) for u,b in act(r,i,A)))

def matrix(X,Y,f):
    return Matrix(len(X),len(Y),lambda i,j:f(X[i],Y[j]))

@cache
def level(r,k):
    X=list(pbw(k,k))
    G=matrix(X,X,lambda B,A:gram(r,B,A))
    J=list(G.rref()[1])
    H=G.extract(J,J).inv() if J else zeros(0,0)
    P=G[:,J]*H
    assert G==G.T==P*G[J,:]
    return X,J,H,P

@cache
def transfer(l,k,r,m):
    assert l or r
    X,J,H,P=level(l,k)
    Y,K,_,Q=level(r,m)
    C=matrix(X,Y,lambda B,A:vertex(l,r,B,A))
    D=C.extract(J,K)
    assert C==P*D*Q.T  # kills both radicals
    return H*D

@cache
def coefficient(B,exps):
    v=Matrix([1])
    r,m=h,0
    for i,k in enumerate(exps+(0,)):
        l=R(0) if i in B else h
        v=transfer(l,k,r,m)*v
        r,m=l,k
    return v[0]

def minor(B,i,j,E):
    a,b,d=B|{i},B|{j},B|{i,j}
    ans=0
    for U in product(*(range(e+1) for e in E)):
        V=tuple(e-u for e,u in zip(E,U))
        ans+=coefficient(B,U)*coefficient(d,V)-coefficient(a,U)*coefficient(b,V)
    return ans

def allcases(n):
    P=range(n)
    for i,j in combinations(P,2):
        for m in range(n+1):
            for W in combinations(P,m):
                B=frozenset(W)
                if i in B or j in B or any(x+1 in B|{i,j} for x in B|{i,j}): continue
                E=tuple(1+int(k in B) if i<k<j else 0 for k in P)
                yield B,i,j,E

def bpz(v,k):
    a,b,d=(2,3,6) if v else (1,2,4)
    return sum((-1)**(k-i)*binomial(-h,k-i)*rf(-h*a,i)*rf(-h*b,i)/
               (rf(-h*d,i)*factorial(i)) for i in range(k+1))

if __name__=='__main__':
    for v in (False,True):
        for k in range(9):
            assert coefficient(frozenset([0] if v else []),(k,))==bpz(v,k)
        print('Primary', '1' if v else 'tau', 'BPZ through 8, Gram ranks',
              [len(level(0 if v else h,k)[1]) for k in range(9)])
    for l,r in ((0,h),(h,h),(h,0)):
        transfer(l,6,r,6)
    count=bad=0
    seen=set()
    for B,i,j,E in allcases(6):
        q=sum(k==2 for k in E)
        predicted=-R(1,10)*R(1,2)**(j-i-2)*R(8,11)**q
        for U in product(*(range(e+1) for e in E)):
            x=minor(B,i,j,U)
            if U==E:
                assert x==predicted
                count+=1
            else:
                assert x==0
                bad+=1
        for S in [B,B|{i},B|{j},B|{i,j}]: seen.add(S)
    assert len(seen)==21
    print('Nine primary channels',len(seen),'exact leading minors',count,'lower coefficients zero',bad)
    print('Examples Q13, Q14, Q15 with vacuum 3:',
          minor(frozenset(),0,2,(0,1,0,0,0,0)),
          minor(frozenset(),0,3,(0,1,1,0,0,0)),
          minor(frozenset([2]),0,4,(0,1,2,1,0,0)))
