"""Independent verifier for the strongest one-sign trial.
Power-basis integration and characteristic coefficients of integer matrices.
"""
import numpy as np
from flint import fmpz_mat
from pathlib import Path
from math import comb,lcm
from fractions import Fraction as F
def ints(m):return fmpz_mat(m.tolist())
def array(m):return np.array([[int(x) for x in row] for row in m.tolist()],object)
def audit():
    u=iter(map(int,Path("certificates/free1.txt").read_text().split()))
    def block(rows,cols):return np.array([[next(u) for _ in range(cols)] for _ in range(rows)],object)
    part=block(10,4*4*68)
    tag=block(20,4).reshape(5,4,4)
    multipliers=block(80,16).reshape(5,16,16)
    free=block(20,64).reshape(5,4,64)
    assert not list(u)
    # Rodrigues formula, differentiating u^j (u-1)^(j+1) and dividing by u-1.
    R=np.zeros((10,10),object)
    for j in range(10):
        v=0
        for k in range(j+1,-1,-1):
            v+=comb(j+1,k)*(-1)**(j+1-k)*comb(k+j,j)
            if k:R[k-1,j]=v
        assert v==0
    x=(R@part).reshape(10,4,4,68)
    adj=np.zeros_like(x)
    for r in range(17):
        s=0 if r==0 else 1+4*((r-1)%4)+(r-1)//4
        adj[:,:,:,4*s:4*s+4]=x[:,:,:,4*r:4*r+4].swapaxes(-2,-1)
    scale=10**13
    den=lcm(*range(1,24))
    denom=4*den*scale**2
    def weight(i,j,t):
        return den//(i+j+t+1)-den//(i+j+t+2)
    def form(v,t):
        g=np.array([[weight(i,j,t) for j in range(10)] for i in range(10)],object)
        b=ints(v.reshape(40,68))
        return array(b.transpose()*ints(np.kron(g,np.eye(4,dtype=object)))*b)
    shared=sum(form(adj[:,a],0)-form(adj[:,a],1) for a in range(4))
    beta=denom//10**17
    assert beta*10**17==denom
    m0=np.array([[5,1],[1,5]],object)
    dz=np.array([[4,0],[0,-4]],object)
    M=np.kron(m0,m0);a=np.kron(dz,m0);b=np.kron(m0,dz)
    denstates=[M+a,M+b,2*M+a-b,2*M-a+b,2*M-a-b]
    total=0
    for row,z in enumerate([0,0,1,2,3]):
        # Construct the integrated Gram test directly from the polynomial.
        mat=-4*form(x[:,z],1)-shared
        for k in range(10):
            v=scale*weight(k,0,0)*(4*x[k,z]-x[k].sum(axis=0))
            mat[:4]+=v
            mat[:,:4]+=v.T
        total+=int(((mat[:4,:4]-beta*tag[row])*denstates[row]).sum())
        mat[:4,:4]=beta*tag[row]
        for c in range(4):
            start=4+16*c
            mat[start:start+16,start:start+16]+=beta*multipliers[row]
            for i in range(4):
                total-=int(beta*(multipliers[row,4*i:4*i+4,4*i:4*i+4]*denstates[row]).sum()) if c==0 else 0
        # Make the skew freedom explicit by giving the two equivalent
        # entries equal and opposite offsets. Iterate only once per pair.
        for i,a1,b1,j in np.ndindex(4,4,4,4):
            q1=4+16*a1+4*b1+j
            q2=4+16*b1+4*a1+i
            if (i,q1)>=(j,q2):continue
            s=mat[i,q1]+mat[j,q2]
            d=beta*(free[row,i,q1-4]-free[row,j,q2-4])
            assert (s+d)%2==0
            mat[i,q1]=mat[q1,i]=(s+d)//2
            mat[j,q2]=mat[q2,j]=(s-d)//2
        if row<2:
            # Substitute psi_i = sign sum_b H_ib psi_b by row/column addition.
            for i,b1 in np.ndindex(4,4):
                mat[4+16*i+5*b1]+=(-1)**row*mat[i]
            for i,b1 in np.ndindex(4,4):
                mat[:,4+16*i+5*b1]+=(-1)**row*mat[:,i]
            mat=mat[4:,4:]
        assert (mat==mat.T).all()
        # det(tI+mat) has only real roots. Strict positive coefficients
        # preclude nonnegative roots, hence all eigenvalues of mat are positive.
        p=(-ints(mat)).charpoly()
        assert all(c>0 for c in p.coeffs()) and len(p.coeffs())==len(mat)+1
        print('positive polynomial',p.degree())
    value=F(total,800*denom)
    # independent upper bound on log 2 from -log(1-1/2)
    cap=sum(F(1,k*2**k) for k in range(1,85))+F(1,85*2**84)
    assert 1+value/cap>F(1270450366546,10**12)
    print('exact excess over one bit in nats',value)
if __name__=='__main__':
    if not __debug__:raise RuntimeError("assertions required")
    audit()
