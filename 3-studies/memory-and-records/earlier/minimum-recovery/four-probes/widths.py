"""Sharpness examples for the general signed tradeoff. Only integer arithmetic."""
from verify import sign,at
from fractions import Fraction

def determinant(rows):
    a=[[Fraction(at(w,i)) for i in range(1,len(rows))] for w in rows[1:]]
    d=1
    for j,row in enumerate(a):
        i=next(i for i in range(j,len(a)) if a[i][j])
        if i!=j:
            d=-d
            a[i],a[j]=a[j],a[i]
            row=a[j]
        d*=row[j]
        for k in range(j+1,len(a)):
            c=a[k][j]/row[j]
            if c:
                a[k]=[v-c*w for v,w in zip(a[k],row)]
    return d


def graph(k):
    n=2*k+2
    R=[0]*n
    def join(i,j):
        assert i!=j
        R[i]|=1<<j
        R[j]|=1<<i
    for j in range(2,k+2):
        join(1,j)
    for j in range(k):
        for i in range(1,k+2):
            if max(0,i-2)!=j:
                join(i,k+2+j)
    assert R[0]==0 and (R[1]^R[2])==((1<<(k+2))-2)
    for t in range(n):
        assert (k-1)*sign(at(R[1]^R[2],t))==sum(sign(at(w,t)) for w in R[k+2:])-1
    det=determinant(R)
    assert det==(-1)**(k+1)*2*(k-1)**2
    m=k+1
    L=Fraction(m,m-2)
    assert m*L>=8 and (m*L==8)==(m==4)
    print(m,L,m*L,n,det,sep='  ')

if __name__=='__main__':
    print("width  L  width*L  objects  active determinant")
    for k in range(2,16):
        graph(k)
