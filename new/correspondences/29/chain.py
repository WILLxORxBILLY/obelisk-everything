"""Rank witnesses over Z[i] reduced mod 101, i -> 10. Chronological pulse order."""
from itertools import product
P=101
def mm(a,b):
    x,y,z,w=a;u,v,s,t=b
    return ((x*u+y*s)%P,(x*v+y*t)%P,(z*u+w*s)%P,(z*v+w*t)%P)
I=(1,0,0,1)
def mat(q):
    a,b,c,d=q
    return tuple(t%P for t in (a+10*b,c+10*d,10*d-c,a-10*b))
def det(v):return (v[0]*v[3]-v[1]*v[2])%P
def rank(rows):
    piv={}
    for v in rows:
        while any(v):
            i=next(i for i,a in enumerate(v)if a)
            if i not in piv:
                f=pow(v[i],-1,P);piv[i]=[f*b%P for b in v];break
            v=[(a-v[i]*b)%P for a,b in zip(v,piv[i])]
    return len(piv)
def block(Q,word='xXyYzZyYZzyYxX'):
    A,B,C,D=map(mat,Q)
    assert all(det(H)for H in (A,B,C,D))
    H={}
    for x,y,z in product(range(2),repeat=3):
        v=I
        for c in word:
            k=c.lower();h={'x':x,'y':y,'z':z}[k]^c.isupper()
            v=mm(((C,D) if k=='y' else (A,B))[h],v)
        H[x,y,z]=v
    W=[[[sum((-1)**(x*i+z*j)*H[x,y,z][a] for x,z in product(range(2),repeat=2))%P
           for a in range(4)] for y in range(2)]for i,j in product(range(2),repeat=2)]
    assert not any(sum(W[3],[]))
    return W[:3]
def stack(W,n):
    T=[[I]]
    for _ in range(n):
        T=[[mm(v,u)for u in row for v in w]for row in T for w in W]
    return [[z for v in row for z in v]for row in T]
def vert(W):
    return [[v[y][2*i+j]for v in W for j in range(2)]for y in range(2)for i in range(2)]
def extend(M):
    return [[w[j] for w in M] for j in range(len(M[0]))]
Q=((1,2,0,0),(1,0,2,0),(1,2,0,0),(1,0,0,2))
R=((2,1,3,4),(1,5,2,-1),(2,0,1,2),(1,-1,4,3))
if __name__=='__main__':
    W=block(Q)
    rows=[stack(W,n) for n in range(1,5)]
    ranks=[rank(M)for M in rows]
    print('shared ranks',ranks,'vertical rank',rank(vert(W)))
    assert ranks==[3,9,26,64]and rank(vert(W))==4
    print('determinants spectator zero',[det(w[0])for w in W])
    assert all(det(w[0])for w in W)
    dual=extend(rows[2])+extend(stack(block(R),3))
    print('two devices, joint column span',rank(dual))
    assert rank(dual)==27
    # Component pencil at each end, 4 x 3 slices, shift-normal form differential.
    basis=[]
    for j in range(25):
        basis.append([int(j==4*a+(b+k))-int(a>=k and a-k<3 and j==16+3*(a-k)+b)
                     for k in range(2)for a in range(4)for b in range(3)])
    assert rank(basis)==24
    print('endpoint tangent rank',rank(basis))
    for n in range(1,4):
        print('n',n,'cut capacity',min(3**s.count(0)*2**s.count(1)*2**(s[0]+s[-1]+sum(i!=j for i,j in zip(s,s[1:])))for s in product(range(2),repeat=n)))
