"""Direct rational pair checks and two omitted-equation adversaries."""
import numpy as np
from itertools import product
from fractions import Fraction as F
from bridge import write
def eig(lam):
    return sorted(set(q*(64*(1+x)*(1+y)-a*b)+lam*(256*a*b-1) for (a,x),(b,y),q in
        product([(1,16),(1,0),(-1,0)],[(1,16),(1,0),(-1,0)],[-1,1])))
spec=eig(38)
m=min(map(abs,spec));M=max(map(abs,spec))
assert (m,M)==(8603,28185)
slack=2*m*m-5*(5*256+4*M)*256
assert slack==2077618 and 2*192**2<5*(5*256+4*18750)*256
def check(y,r=1):
    # real normalized x=y/16, shape 16 x 16 x E x Q
    assert (y*y).sum()==256
    z=y.reshape(256*r,-1)
    h=(z@z.T).reshape(16,16,r,16,16,r)
    v=h.swapaxes(0,3)
    S=h+v+h.swapaxes(1,4)+v.swapaxes(1,4)
    T=np.einsum('abmabn->mn',h)
    W=64*S-np.kron(np.eye(256,dtype=int),T).reshape(h.shape)
    P=np.trace(h,axis1=2,axis2=5).reshape(256,256)
    j=F(int(((P-np.eye(256,dtype=int))**2).sum()),256**2)
    f=F(int((W*W).sum()),256**4)
    # independent pair evaluation using row contractions, no full pair storage
    Y=y.reshape(256,-1)
    L=(y.transpose(0,1,3,2).reshape(-1,r)@y.transpose(0,1,3,2).reshape(-1,r).T).reshape(16,16,-1,16,16,y.shape[-1])
    val=0
    for X in [np.einsum('abqabp->qp',L),np.einsum('abqcbp->aqcp',L),
              np.einsum('abqadp->bqdp',L),L]:
        val+=int((X*X.swapaxes(X.ndim//2-1,-1)).sum())
    pq=F(val,4*256**2)-F(int((L*L).sum()),256**3)
    assert pq==f and (P==Y@Y.T).all()
    return [str(f),str(j)]
def mul(n,i,j):
    if n==1:return 1
    h=n//2;u,v=i%h,j%h
    if i<h and j<h:return mul(h,u,v)
    if i<h:return mul(h,v,u)
    if j<h:return (-1 if v else 1)*mul(h,u,v)
    return (1 if v else -1)*mul(h,v,u)
def run():
    Y=np.zeros((16,16,1,32),dtype=np.int64)
    for i,j in product(range(16),repeat=2):
        Y[i,j,0,16*(i//8)+8*(j//8)+(i%8^j%8)]=mul(8,i%8,j%8)
    assert check(Y)==['0','7/256']
    # Coordinate sender at q=32.
    # Sum diagonal and off-diagonal symmetric projection norms.
    S=np.zeros((8,8),int)
    for i,j in product(range(8),repeat=2):
        M=np.zeros_like(S);M[i,j]=1
        S[i,j]=2*int(((M+M.T)**2).sum())-int(i==j)
    cost=F(int(S.sum()),64*256)
    assert cost==F(35,2048)
    write('spectrum',dict(eigen256=spec,slack=slack,d=8192*28,s256=18495*28+38*65535,
         productOnly=check(Y),isometryOnly=[str(cost),'0']))
    print('pair spectrum',spec,slack)
if __name__=='__main__':run()
