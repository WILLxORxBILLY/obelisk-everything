"""Graph and word equality, double-skew constants, explicit channel checks."""
import numpy as np, ast,json,sys
from pathlib import Path
from fractions import Fraction as F
assert __debug__
d=Path(sys.argv[1])
data=json.loads((d/'paths.json').read_text())
for k in 'EU':
    r=ast.literal_eval((d/('Closure'+k+'.obl')).read_text().splitlines()[0].split('compare = ')[1].split('}')[0])
    q=json.loads(Path('../joint/data/charts.json').read_text())[k]['q']
    for x in range(256):
        L={x}
        for j in range(5):
            S={0}
            for a in L:S|={y^a for y in S}
            assert len(S)==2**data[k]['ranks'][j][x]
            L|={1<<i for i,row in enumerate(r) if any((y&row).bit_count()%2 for y in L)}
    skew=[x for x in range(256) if q[x]]
    paired=[sum(not D[x] and not D[y] for x in skew for y in skew) for D in data[k]['levels']]
    assert paired[1]<=9 and paired[2]==0
    print(k,'1280 critical graph equalities, double-skew pairs surviving',paired)
for left,want in [(9,F(1,3200)),(0,F(3,6400))]:
    assert (F(256**2,32)-256)/2-32==864
    assert F(2*(864-left*32),14400*256)==want
# Check normalized Choi contraction directly on small rectangular isometries
# V with integer Gaussian entries and V*V = 8I, keeping all sums unscaled.
for phase in [1,1j,-1j]:
    A=np.array([[1]])
    for _ in range(3):A=np.kron(A,[[1,1],[1,-1]])
    V=(np.diag([1,1,phase,1,1,phase,1,1])@A[:,:4]).reshape(2,4,4)
    C=np.einsum('emi,fni->emfn',V,V)
    J=np.einsum('emi,fmj->iejf',V,V.conj())
    assert np.sum(C*C.conj().transpose(2,1,0,3))==np.sum(J*J.transpose(0,3,2,1))
# In an invariant two-label block, a retained sign of visibility u gives
# exactly u times the off-diagonal response. Paired and unused sectors.
for n in range(1,13):
    m=12
    S=F(2*m*n,m*m+n*n);C=F(m*m-n*n,m*m+n*n)
    for u in [F(0),F(1,7),F(1,2),F(1)]:
        prob=[]
        for z in (1,-1):
            for s in (1,-1):
                t=F(0)
                for mark in (1,-1):
                    for late in (1,-1):
                        for read in (1,-1):
                            # averaged over the early swap eigenspaces
                            K=z*S*late*read
                            t+=(1+mark*K)*(1+mark*u*late*read)/16
                prob.append((t+F(1,2))/2)
                assert prob[-1]==F(1,2)+z*u*S/4
        V=(prob[0]-prob[-1])/2
        R=(1-C)/4
        assert V*V==u*u*R*(F(1,2)-R)
print('two-slot Choi contractions, exact 48 sign readouts and both bias floors PASS')
