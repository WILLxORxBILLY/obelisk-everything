"""1. Explanation to test: finite carry phases see nothing at all, for ANY two spaces of the same size (prediction made before running).
   Test on size 24, d24 against golay, which differ already for ONE word.
2. What does real space need?  Same sums, but with other weights h(m.Qm) in place of the Gaussian."""
import numpy as np, json, itertools
from carry import W_e8, W_d16, KE, idx, real
rng=np.random.default_rng(11)
D=json.load(open('../14-size24/codes.json'))
def span(B):
    v=np.zeros(1,np.int64)
    for b in B: v=np.concatenate([v,v^b])
    return v
pc=lambda v:np.array([bin(int(x)).count('1') for x in v])
def hist2(W):   # pairs of words: counts of columns 01, 10, 11
    H={}
    w=pc(W)
    for i in range(0,len(W),256):
        u=W[i:i+256,None]; b=np.vectorize(lambda x:bin(int(x)).count('1'))(u&W[None]); a=w[i:i+256,None]-b; c=w[None]-b
        k=(a*625+c*25+b).ravel(); uk,n=np.unique(k,return_counts=True)
        for x,y in zip(uk.tolist(),n.tolist()): H[x]=H.get(x,0)+y
    return H
def W1(w,psi): return sum(psi[:,0]**(24-x)*psi[:,1]**x for x in w)
def W2(H,psi):
    t=0
    for k,n in H.items():
        a,c,b=k//625,(k//25)%25,k%25; t=t+n*psi[:,0]**(24-a-b-c)*psi[:,2]**a*psi[:,1]**c*psi[:,3]**b   # column = (bit of word1, bit of word2)
    return t
def finite(g,k,n):
    M=2**(k+1); ms=np.array(list(itertools.product(range(M),repeat=g))); par=[idx(v) for v in ms%2]; out=np.zeros((n,2**g),complex)
    for r in range(n):
        A=rng.integers(0,2**(k+3),(g,g)); S=np.triu(A)+np.triu(A,1).T; ph=np.exp(2j*np.pi*np.einsum('ij,jk,ik->i',ms,S,ms)/2**(k+2))
        out[r]=np.bincount(par,weights=ph.real,minlength=2**g)+1j*np.bincount(par,weights=ph.imag,minlength=2**g)
    return out
Wd=span(D['d24']['B']); Wg=span(D['golay']['B']); wd,wg=pc(Wd),pc(Wg); Hd,Hg=hist2(Wd),hist2(Wg)
rel=lambda a,b:np.abs(a-b)/np.maximum(np.abs(a),np.abs(b)).clip(1e-300)
x=rng.standard_normal((20,4))+1j*rng.standard_normal((20,4))
print('1. d24 against golay.  bits, one word: relative difference %.2f;  two words: %.2f'%(rel(W1(wd,x[:,:2]),W1(wg,x[:,:2])).max(),rel(W2(Hd,x),W2(Hg,x)).max()))
for k in (1,2):
    p1=finite(1,k,300); p2=finite(2,k,300); print('   with %d carry bit(s): one word, largest relative difference %.1e;  two words %.1e'%(k,rel(W1(wd,p1),W1(wg,p1)).max(),rel(W2(Hd,p2),W2(Hg,p2)).max()))
x=real(1,20,40)[:,:2]; print('   real space, one vector: relative difference from %.1e to %.1e'%(rel(W1(wd,x),W1(wg,x)).min(),rel(W1(wd,x),W1(wg,x)).max()))
print('\n2. size 16, three vectors.  Weights h(m.Qm/2) for 30 random Q:')
def radial(g,h,n,N):
    z=np.array(list(itertools.product(range(-N,N+1),repeat=g))); par=[idx(v) for v in z%2]; out=np.zeros((n,2**g))
    for r in range(n):
        B=rng.standard_normal((g,g)); Q=B@B.T/g+0.6*np.eye(g); t=np.einsum('ij,jk,ik->i',z,Q,z)/2; out[r]=np.bincount(par,weights=h(t),minlength=2**g)
    return out
for nm,h in (('exp(-pi t)  (Gaussian)',lambda t:np.exp(-np.pi*t)),('exp(-3 t^2)',lambda t:np.exp(-3*t*t)),('exp(-4 sqrt t)',lambda t:np.exp(-4*np.sqrt(t))),('(1+t)^-8',lambda t:(1+t)**-8.),('exp(-pi t)+0.01 exp(-2 pi t)',lambda t:np.exp(-np.pi*t)+.01*np.exp(-2*np.pi*t))):
    p=radial(3,h,30,9); r=rel(W_e8(p,KE[3])**2,W_d16(p,3)); print('   %-30s relative difference: largest %.1e'%(nm,r.max()))
print('\n3. The other weights, one vector, d24 against golay (do they see the one-word difference?):')
for nm,h in (('exp(-3 t^2)',lambda t:np.exp(-3*t*t)),('exp(-4 sqrt t)',lambda t:np.exp(-4*np.sqrt(t))),('(1+t)^-8',lambda t:(1+t)**-8.)):
    p=radial(1,h,10,40); r=rel(W1(wd,p),W1(wg,p)); print('   %-16s relative difference from %.1e to %.1e'%(nm,r.min(),r.max()))
