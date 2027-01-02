"""Report 176. Rebuild the product and the observation directly from 164."""
from pathlib import Path
import sys
sys.path.insert(0, str(Path(__file__).resolve().parents[2]/'resolve26'/'charged'))
from bank import B,M,d,P as ports,mask
import numpy as np
assert __debug__
A=np.array([[B(i,j) for j in M] for i in M],dtype=np.int64)
ones=np.ones(120,dtype=np.int64)
I=np.eye(120,dtype=np.int64)
assert (A@A==32*I+4*A+24).all() and (A@ones==56).all()
H=np.array([[(-1)**((mask(i)&k).bit_count()%2)*B(i,d) for i in M]for k in range(32)])
Y=(H[:16]+H[31:15:-1])//2
K=Y[1:]
assert np.array_equal(Y@Y.T,32*np.eye(16)) and np.array_equal(K@ones,np.zeros(15))
turn=[[M.index(j^(i*B(i,j)))for j in M]for i in M]
ids=np.array(turn)
assert np.all(np.sort(ids,axis=1)==np.arange(120))
assert np.array_equal(np.take_along_axis(ids,ids,axis=1),np.tile(np.arange(120),(120,1)))
# F(x)_w sums x_i x_{T_i w}. Formula usable on integer and Fraction objects.
def F(x):
    return x@x[ids]
# Jacobian by hit, silent target and silent actor terms.
xor=np.zeros(256,dtype=int)
xor[M]=np.arange(120)
xor=xor[np.bitwise_xor.outer(M,M)]
def jac(w):
    return 2*w[xor]*A+np.diag(w.sum()-A@w)+w[:,None]*(1-A)
for w in [ones, np.arange(120), I[43]]:
    assert np.array_equal(jac(w)@w,2*F(w))
assert np.array_equal(jac(ones),64*I+A+1)
D=30*(A+4*I)-15
assert np.array_equal(D@D,360*D) and np.array_equal(D@ones,0*ones)
assert np.array_equal(K@D@K.T,3840*np.eye(15))
