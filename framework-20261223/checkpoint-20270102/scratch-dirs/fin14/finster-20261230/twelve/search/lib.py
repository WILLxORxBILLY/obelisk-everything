"""trace-4 units.  L0 = R - S^2/4 (causal Lagrangian), Q = S^2 (size), R = sum |l|^2, S = sum |l|, l = eigenvalues of xy.  action at k: L0 + k Q"""
import numpy as np
I2=np.eye(2);Xp=np.array([[0,1],[1,0]]);Y_=np.array([[0,-1j],[1j,0]]);Z_=np.diag([1,-1]);G=np.array([np.kron(Xp,I2),np.kron(Z_,I2),np.kron(Y_,Xp),np.kron(Y_,Z_),np.kron(Y_,Y_)])
def words(t2=2.): return np.array([np.eye(4)+s*t2**.5*g for g in G for s in (1,-1)])
def LQ(x,y):
    l=np.abs(np.linalg.eigvals(x@y)); s=l.sum(-1); return (l*l).sum(-1)-s*s/4,s*s
def pts(v): # v (...,32) -> at most two positive, two negative eigenvalues, trace 4
    a=(v[...,0:8]+1j*v[...,8:16]).reshape(v.shape[:-1]+(4,2)); b=(v[...,16:24]+1j*v[...,24:32]).reshape(v.shape[:-1]+(4,2)); x=a@np.conj(np.swapaxes(a,-1,-2))-b@np.conj(np.swapaxes(b,-1,-2)); t=np.einsum('...ii->...',x).real; return x*(4/np.where(np.abs(t)<1e-9,1e-9,t))[...,None,None],t
