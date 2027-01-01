"""Separate replay in spectral coordinates. No chain or generator imports."""
from flint import nmod_mat
from math import comb,prod
import json
from itertools import combinations

assert __debug__
def evals(m):
    g=2**(m+1)
    d=[1+2**(m+1-i)-2**i for i in range(m+1)]
    # Expand the original A at every node with denominator g^m
    A=[sum(2**(i*(i+3)//2)*prod(u-y for y in d[m+1-i:])*g**(m-i)
            for i in range(m+1)) for u in d]
    return d,A

def replay():
    for k,W in json.load(open('seeds.json')).items():
        m=int(k)
        d,A=evals(m)
        N=sum(W)
        assert min(W)>0 and len(W)==2*m+1
        P=[sum(x*u**j*d[0]**(2*m-j) for j,x in enumerate(W)) for u in d]
        assert all(y*A[0]==P[0]*z for y,z in zip(P,A))
        assert N//(N&-N)==A[0]//(A[0]&-A[0])
        assert N>2**(m*(m+1))
    print('Independent A(x) equality on every node and required odd part, m=2..14')
    p=2**31-1
    for m in range(2,11):
        d,A=evals(m)
        C=[[pow(u,j,p) for u in d]for j in range(2*m+1)]
        Z=[x%p for x in A]
        count=0
        bad=[]
        for I in combinations(range(2*m+1),m):
            if not nmod_mat([C[i] for i in I]+[Z],p).det():
                bad.append(I)
            count+=1
        assert count==comb(2*m+1,m) and bad==([(1,2)] if m==2 else [])
        print('Direct node determinants mod',p,'m',m,'total',count,'singular',bad,flush=True)
if __name__=='__main__':replay()
