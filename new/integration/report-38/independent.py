"""Checks on the trial, without forming a tensor power of length 6149."""
from fractions import Fraction as R
from sectors import bank,minimum,twirl
import numpy as np
import json
from itertools import product
def mul(n,i,j):
    if n==1:return 1
    h=n//2;u,v=i%h,j%h
    if i<h and j<h:return mul(h,u,v)
    if i<h:return mul(h,v,u)
    if j<h:return (-1 if v else 1)*mul(h,u,v)
    return (1 if v else -1)*mul(h,v,u)
def octagon():
    Y=np.zeros((16,16,16),complex)
    for i,j in product(range(16),repeat=2):
        Y[i,j,8*(i//8)+(i%8^j%8)]=mul(8,i%8,j%8)*1j**(j//8)
    def check(Y):
        y=Y.reshape(256,16)
        t=(y@y.conj().T).reshape(16,16,16,16)
        S=t+t.transpose(2,1,0,3)
        return (np.array_equal((S+S.transpose(0,3,2,1)).reshape(256,256),4*np.eye(256)),
            np.array_equal(y.conj().T@y,16*np.eye(16)))
    assert check(Y)==(True,True)
    Y[0,0]*=-1
    assert check(Y)==(False,True)
    print('complex octonion, rank 16, one sign adversary rejected')
def direct(n,r):
    # Rebuild the two-copy expectations by conditioning on the Q sign.
    q=32; D=256; w=3; u=135
    f=minimum(n,q)
    hits=[R(1,D),0,R(w,D*8)]
    switched=[R(1,8),R(u,D*32),R(18495,D**2)]
    M=[sum((1+s*f)/2*(a+s*b)/(1+R(s,q))for s in [-1,1])for a,b in zip(hits,switched)]
    M[0]-=R(1,D)
    data=bank(n,r)
    assert tuple(M)==data['main']
    if r==4:
        # Check the two tensor basis coefficients, for I and the swap on Q.
        a,b=data['weights'][:2]
        for sign in [-1,1]:
            coef=a*(1+sign*f)/(1+R(sign,32))+b*(1+sign)/(1+R(sign,32))
            assert coef==1
            if sign>0:assert coef!=a*(1+sign*f)/(1+R(sign,32))
    return data
def roots():
    # Count the *entire* response distribution of pairs of local charge forms.
    A=[-32,-16,-8,0,8,16,32,64]
    S=[(i,j,h)for i,j,h in product(A,A,[-8,8]) if i+j+h==-48]
    assert S==[(-32,-8,-8),(-8,-32,-8)]
    assert 256+16*(1-8)-8==136
    print('equality Gauss candidates',S)
def test():
    octagon();roots()
    for n,r in product([32,33,1024,1162,1163,6067,6068,6116,6117,6149,6150],[4,8,28]):
        data=direct(n,r)
        x,y,z=data['weights']
        a,b,c=data['main'],data['high'],data['low']
        out=[x*u+y*v+z*w for u,v,w in zip(a,b,c)]
        assert out==[0,0,data['score']]
        assert a[0]<0 and a[1]<0
        if r!=4:assert x*a[0]+y*b[0]<0 and x*a[1]+z*c[1]<0
    print('sector reassembly and dropped comparisons checked')
if __name__=='__main__':test()
