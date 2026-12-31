"""A connected, quadratic-cost ambiguity family. Independent finite controls."""
from model import *
assert __debug__
def check_prefix():
    for v,word in [(0,[1,2,4,8,1,64,4,128,8]),(1,[1,4,8,2,64,4,128,8,1])]:
        H=[(0,i) for i in (1,2,3)]+[(i,i+4) for i in range(4)]
        if v:H+=[(1,2),(1,3)]
        A=table(rows(H))
        x=word[0]
        for b in word[1:]:
            assert polar(A,b,x)
            x^=b
        assert x==194
def family(a,b):
    h=1+a+b;n=2*h
    E=[(0,i) for i in range(1,h)]+[(i,h+i) for i in range(h)]
    left=range(1,1+a);right=range(1+a,h)
    base=rows(E,n);A=table(base)
    assert rank(base)==n
    for bits in product([v for v in range(1<<b) if v.bit_count()%2==0],repeat=a):
        D=E+[(i,j) for i,j in product(left,right) if bits[i-1]>>(j-a-1)&1]
        F=axes(n)
        for i in left:
            F[i]^=bits[i-1]<<(h+a+1)
        assert gram(A,F)==rows(D,n) and rank(F)==n
        dist=length(D,n)
        for u,v in combinations(range(n),2):
            i,j=sorted((u%h,v%h))
            span=0 if i==j else 1 if (i,j) in D else 2
            assert dist[u][v]==span+u//h+v//h
    print('even rows',a,b,'places',n,'frames',2**(a*(b-1)),'optimal probes',a*(b-1))
if __name__=='__main__':
    check_prefix()
    for a,b in [(1,2),(2,3),(3,4)]:family(a,b)
    e=[x for x in pairs if x not in [(0,1),(0,2)]]
    e1=[x for x in e if x!=(1,3)]
    for G in [e,e1]:
        R=rows(G)
        assert rank(R)==8 and len(close(table(R),axes(8)))==120
    assert [x for x in pairs if length(e)[x[0]][x[1]]!=length(e1)[x[0]][x[1]]]==[(1,3)]
    print('Full-fibre one-pair ambiguity confirmed')
