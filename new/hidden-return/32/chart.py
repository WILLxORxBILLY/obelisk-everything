"""The original eight ordered offers. R is 108 times the blind projector."""
from pathlib import Path
import json
import numpy as np
from collections import Counter
L=[1<<j for j in range(8)]
hist=[22,41,73,134,97,146,148,104]
def B(x,y):return sum((y&r).bit_count() for i,r in zip(L,hist) if x&i)%2
def q(x):
    return (x.bit_count()+sum(B(i,x%(i))for i in L if x&i))%2
def turn(a,x):return x^(a*B(a,x))
E=[x for x in range(1,256)if not q(x)]
O=[x for x in range(1,256)if q(x)]
n=len(E)
assert n==135
per={a:np.array([E.index(turn(a,x))for x in E]) for a in L}
signs=np.array([[1-2*B(i,x)for x in E]for i in range(256)],dtype=np.int64)
C=(1-signs[E])//2
R=36*np.eye(n,dtype=np.int64)-9*C+4
assert (R@R==108*R).all() and R.trace()==50*108
assert all((R[np.ix_(v,v)]==R).all() for v in per.values())
t,u=np.loadtxt('data/phase.txt',dtype=np.int64)
assert (R@t==108*t).all() and (R@u==108*u).all()
assert (t*t+15*u*u==16).all()
for v in per.values():assert 5*(t[v]@t+15*(u[v]@u))==2*2160
def outer(a,b):
    return np.outer(a,a)+15*np.outer(b,b),np.outer(b,a)-np.outer(a,b)
a0,b0=outer(t,u)
# Q/2160 and its two-column deletion F/45360
Q=(20*R-a0,-b0)
def plane(a):
    v=per[a]
    c,h=5*t[v]-2*t,5*u[v]-2*u
    x,y=outer(c,h)
    return 21*Q[0]-x,21*Q[1]-y
def pencil(a):
    v=per[a]
    f,g=plane(a)
    def times(s,h):
        return np.hstack([s[:,None]*f+15*h[:,None]*g,s[:,None]*g-h[:,None]*f])
    A=times(t+t[v],u+u[v])
    d,e=np.hsplit(times(t-t[v],u-u[v]),2)
    return A,np.hstack([-15*e,d])
def labels():
    one=two={0,1}
    for k in range(7):
        yield sorted(one),sorted(two)
        one=one|{turn(a,x)for a in L for x in one}
        two=two|{turn(a,x)for x in two for a in L}|{x^1 for x in one}
