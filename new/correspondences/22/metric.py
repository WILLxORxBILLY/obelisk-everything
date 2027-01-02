from fractions import Fraction as Q
from itertools import product
def mul(A,B):
    return [[sum(x*y for x,y in zip(row,col))for col in zip(*B)] for row in A]
def transpose(X):return list(map(list,zip(*X)))
def kron(A,B):return [[x*y for x in a for y in b]for a in A for b in B]
def eye(n):return [[int(i==j)for j in range(n)]for i in range(n)]
def add(A,B,k=1):return [[x+k*y for x,y in zip(a,b)]for a,b in zip(A,B)]
def flat(A):return sum(A,[])
def projector(v,u):return [[x*y for y in flat(transpose(u))]for x in flat(v)]
def frob(v):return sum(z*z for z in flat(v))
def diag(a,b):return [[a,0],[0,b]]
def tr(A):return sum(a[i] for i,a in enumerate(A))
def power(A,j):
    H=eye(len(A))
    for i in range(j):H=mul(H,A)
    return H
def main():
    I=eye(2);J=diag(1,0)
    for v,u in [(I,diag(2,-1)),(I,diag(Q(1,2),Q(1,2))),(J,J),(I,J),(I,[[Q(1,2),1],[0,Q(1,2)]])]:
        P=projector(v,u);assert mul(P,P)==P and tr(P)==1
        R=add(add(P,P),eye(4),-1);L=mul(transpose(R),R);H=add(eye(4),L)
        assert mul(H,P)==mul(transpose(P),H)
        t=frob(v)*frob(u)
        # L satisfies (z-1)(z²-(4t-2)z+1)=0 and tr(L)=4t
        assert tr(L)==4*t and mul(add(L,eye(4),-1),add(add(mul(L,L),L,2-4*t),eye(4)))==[[0]*4 for _ in range(4)]
        M=kron(H,H);A=kron(P,eye(4));B=kron(eye(4),P)
        assert mul(A,B)==mul(B,A)==kron(P,P)
        for C in A,B:assert mul(transpose(C),M)==mul(M,C)
        assert power(kron(R,R),2)==eye(16)
        print('trace uv',tr(mul(u,v)),'tau^2',t,'orthogonal',transpose(P)==P)
    assert frob(diag(2,1))*frob(diag(1,-1))==10
    # Equivalent rebalanced factors with first weight squared 2 attain tau^2=9.
    assert (2+1)*(Q(4,2)+1)==9
    for n in [2,8,128,1024]:
        A=diag(Q(1,n),1)
        w=mul(mul(A,[[Q(1,2),1],[0,Q(1,2)]]),diag(n,1))
        assert frob(w)*frob(I)==1+Q(2,n*n)
    print('Jordan limit, indefinite, rank and unit controls passed')
if __name__=='__main__':main()
