"""Bits, then bits plus carry.  A real vector of the size-16 spaces is m = a + 2c: a bit word a, and a carry c.
W_C(psi) is the table of g words read together, with each column a weighted by psi_a.
  bits:          psi_a free numbers                    (the plain table)
  k carry bits:  psi_a = sum over m = a (mod 2), m mod 2^(k+1), of exp(2 pi i S[m] / 2^(k+2))   (S a whole symmetric matrix)
  real:          psi_a = sum over m = a (mod 2), all whole m, of exp(pi i Omega[m] / 2)
D_g = W_{e8 e8} - W_{d16}.  Where is D_g zero?"""
import numpy as np, itertools
rng=np.random.default_rng(7)
def cols(g): return [np.array(v) for v in itertools.product((0,1),repeat=g)]
idx=lambda v:int(''.join(map(str,v)),2)
def e8_keys(g):     # e8 = affine functions on F_2^3: column at x is A x + b
    X=np.array(list(itertools.product((0,1),repeat=3))); K={}
    for A in itertools.product((0,1),repeat=3*g):
        A=np.array(A).reshape(g,3)
        for b in itertools.product((0,1),repeat=g):
            k=tuple(sorted(idx((A@x+np.array(b))%2) for x in X)); K[k]=K.get(k,0)+1
    return np.array(list(K.keys())),np.array(list(K.values()),float)
def W_e8(psi,KE):  K,n=KE; return (np.prod(psi[:,K],axis=2)*n).sum(1)          # psi: (batch, 2^g)
def W_d16(psi,g):  # pairs (s+h, h); s = glue choice, h summed with parity enforced by t
    V=cols(g); out=0
    for s in V:
        for t in V:
            F=sum(((-1)**int(t@h))*psi[:,idx((s+h)%2)]*psi[:,idx(h)] for h in V); out=out+F**8
    return out/2**g
def brute(psi,g,words):   # check: sum over all g-tuples of words
    t=0
    for tup in itertools.product(words,repeat=g):
        c=[idx([(w>>(15-i))&1 for w in tup]) for i in range(16)]; t=t+np.prod(psi[:,c],axis=1)
    return t
def span(B):
    v=[0]
    for b in B: v=v+[x^b for x in v]
    return v
h8=[0b11110000,0b11001100,0b10101010,0b11111111]; E=span([b<<(8*i) for i in range(2) for b in h8]); Dw=span([0b1111<<(2*i) for i in range(7)]+[sum(1<<(2*i) for i in range(8))])
KE={g:e8_keys(g) for g in (1,2,3,4)}
def finite(g,k,n):
    M=2**(k+1); ms=np.array(list(itertools.product(range(M),repeat=g))); par=[idx(v) for v in ms%2]; out=np.zeros((n,2**g),complex)
    Ss=[]
    for r in range(n):
        A=rng.integers(0,2**(k+3),(g,g)); S=np.triu(A)+np.triu(A,1).T; Ss.append(S)
        ph=np.exp(2j*np.pi*np.einsum('ij,jk,ik->i',ms,S,ms)/2**(k+2))
        out[r]=np.bincount(par,weights=ph.real,minlength=2**g)+1j*np.bincount(par,weights=ph.imag,minlength=2**g)
    return out
def real(g,n,N):
    z=np.array(list(itertools.product(range(-N,N+1),repeat=g))); par=[idx(v) for v in z%2]; out=np.zeros((n,2**g),complex)
    for r in range(n):
        B=rng.standard_normal((g,g)); Y=B@B.T/g+0.6*np.eye(g); X=rng.standard_normal((g,g)); X=(X+X.T)/2; Om=X+1j*Y
        ph=np.exp(1j*np.pi*np.einsum('ij,jk,ik->i',z,Om,z)/2); out[r]=np.bincount(par,weights=ph.real,minlength=2**g)+1j*np.bincount(par,weights=ph.imag,minlength=2**g)
    return out
if __name__=='__main__':
    x=rng.standard_normal((3,4))+1j*rng.standard_normal((3,4)); xd=x/abs(x).max()
    print('check of the fast formulas at g=2 against all pairs of words:',np.allclose(W_e8(x,KE[2])**2,brute(xd*abs(x).max(),2,E),rtol=1e-9) or np.allclose(W_e8(x,KE[2])**2,brute(x,2,E)),np.allclose(W_d16(x,2),brute(x,2,Dw)))
    def rel(g,psi): a=W_e8(psi,KE[g])**2; b=W_d16(psi,g); return np.abs(a-b)/np.maximum(np.abs(a),np.abs(b)).clip(1e-300)
    print('\nBITS (psi free): largest relative difference')
    for g in (1,2,3,4): print('   g=%d  %.1e'%(g,rel(g,rng.standard_normal((50,2**g))+1j*rng.standard_normal((50,2**g))).max()))
    print('\nWITH CARRY: psi from k carry bits, at random whole S; count of S where the difference is not zero (relative > 1e-9)')
    for k in (1,2,3):
        for g in (2,3,4):
            n=4000 if g<4 else 1500; p=finite(g,k,n); a=W_e8(p,KE[g])**2; b=W_d16(p,g); big=np.maximum(np.abs(a),np.abs(b)); nz=big>1e-6*np.median(big[big>0]) if (big>0).any() else big>0
            r=np.abs(a-b)[nz]/big[nz]; print('   k=%d g=%d   not zero at %4d of %4d   (largest relative %.1e)'%(k,g,(r>1e-9).sum(),nz.sum(),r.max() if len(r) else 0))
    print('\nREAL (psi = theta sums at random Omega): relative difference')
    for g,N in ((2,14),(3,10),(4,7)): r=rel(g,real(g,30,N)); print('   g=%d  smallest %.1e  largest %.1e'%(g,r.min(),r.max()))
