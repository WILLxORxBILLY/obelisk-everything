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
