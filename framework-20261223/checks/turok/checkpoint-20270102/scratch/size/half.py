"""The Gaussian with every weight a power of 1/2, the record's forced probability:  w(m) = (1/2)^(m.Y.m/2), Y a whole even form.
1. Three words: does the tie hold, and how does it depend on how many whole numbers are used (|m_i| <= N)?
2. Four words: do the twins differ?   3. A digit part, w(m) * e^(c * number of odd entries): does the tie survive?"""
import numpy as np, itertools, sys
sys.path.insert(0,'../final/16-carry'); from carry import W_e8, W_d16, KE, idx
def psi(Y,N,c=0.0):
    g=len(Y); z=np.array(list(itertools.product(range(-N,N+1),repeat=g))); par=[idx(v) for v in z%2]
    e=np.einsum('ij,jk,ik->i',z,np.array(Y),z)//2; w=0.5**e*np.exp(c*(z%2).sum(1)); return np.bincount(par,weights=w,minlength=2**g)[None]
rel=lambda a,b:float(abs(a-b)/max(abs(a),abs(b)))
A3=[[2,1,0],[1,2,1],[0,1,2]]; B3=[[2,-1,0],[-1,4,1],[0,1,2]]
print('1. three words, weights (1/2)^(m.Y.m/2): relative difference by the range of whole numbers used')
for nm,Y in (('A3',A3),('B3',B3)): print('   Y=%s:'%nm,'  '.join('N=%d %.0e'%(N,rel(W_e8(p,KE[3])[0]**2,W_d16(p,3)[0])) for N in (1,2,3,4,5,8) for p in [psi(Y,N)]))
D4=[[2,-1,-1,-1],[-1,2,0,0],[-1,0,2,0],[-1,0,0,2]]; A4=[[2,-1,0,0],[-1,2,-1,0],[0,-1,2,-1],[0,0,-1,2]]
print('2. four words, N=6:')
for nm,Y in (('D4',D4),('A4',A4)): p=psi(Y,6); print('   Y=%s: relative difference %.2e'%(nm,rel(W_e8(p,KE[4])[0]**2,W_d16(p,4)[0])))
print('3. three words, Y=A3, N=8, with a digit part e^(c * number of odd entries):')
for c in (0.0,0.1,0.5): p=psi(A3,8,c); print('   c=%.1f: relative difference %.1e'%(c,rel(W_e8(p,KE[3])[0]**2,W_d16(p,3)[0])))
print('4. four words again, with the form scaled by a whole number k: weights (1/2)^(k m.Y.m/2), still powers of 1/2')
for nm,Y in (('D4',D4),('A4',A4)):
    out=[]
    for k in (1,2,3,4,6,8,12,16):
        p=psi([[k*v for v in r] for r in Y],6); out.append('k=%d %.1e'%(k,rel(W_e8(p,KE[4])[0]**2,W_d16(p,4)[0])))
    print('   Y=%s:'%nm,'  '.join(out))
print('   and three words, A3 scaled the same way, for comparison:','  '.join('k=%d %.0e'%(k,rel(W_e8(p,KE[3])[0]**2,W_d16(p,3)[0])) for k in (1,4,8,16) for p in [psi([[k*v for v in r] for r in A3],8)]))
