"""Words made of m cells (numbers mod 2^m), phase counted mod 2^k.  The record's rule (p,x,z)(q,u,w) = (p+q+2zu, x+u, z+w).
Grouping defect: 2[z1 x2 + (z1+z2 mod 2^m) x3 - z2 x3 - z1 (x2+x3 mod 2^m)]  (the phase part of (ab)c minus a(bc)).
1. For which k is it zero for all words?   2. Is dropping the last cell a map that keeps the rule?
3. Readers built from finitely many cells: random weights, and pure phases."""
import numpy as np, itertools, sys
for m in range(1,7):
    n=2**m; z1,x2,z2,x3=np.meshgrid(*[np.arange(n)]*4,indexing='ij')
    D=2*(z1*x2+((z1+z2)%n)*x3-z2*x3-z1*((x2+x3)%n))
    ok=[k for k in range(1,m+5) if (D%2**k==0).all()]
    z,u=np.meshgrid(np.arange(2*n),np.arange(2*n),indexing='ij'); tower=((2*z*u-2*(z%n)*(u%n))%(2**(m+1))==0).all()
    print('%d cell(s): rule consistent up to phase mod 2^%d = %d, not beyond;  dropping a cell keeps the rule: %s'%(m,max(ok),2**max(ok),tower))
sys.path.insert(0,'../16-carry'); from carry import W_e8, W_d16, KE, idx
rng=np.random.default_rng(4)
def reader(f,K):   # f: weights on (Z/2^K)^3 -> parity sums psi_a
    ms=np.array(list(itertools.product(range(2**K),repeat=3))); par=[idx(v) for v in ms%2]
    return np.array([np.bincount(par,weights=fi.real,minlength=8)+1j*np.bincount(par,weights=fi.imag,minlength=8) for fi in f])
rel=lambda a,b:np.abs(a-b)/np.maximum(np.abs(a),np.abs(b))
for K in (2,3):
    N=8**K; f=rng.standard_normal((200,N))+1j*rng.standard_normal((200,N)); p=reader(f,K); r=rel(W_e8(p,KE[3])**2,W_d16(p,3))   # random sign, so the sums do not crowd together
    print('random weights on %d cells per place: three words differ in %d of 200 (smallest relative difference %.1e)'%(K,(r>1e-9).sum(),r.min()))
