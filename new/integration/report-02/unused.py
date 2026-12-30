"""Run from report-02. Reuse the previous exact assembly, count simple roots here."""
import os,sys,json
from pathlib import Path
import numpy as np
dest=Path('certificates/unused.json').resolve()
os.chdir('../report-01')
sys.path.insert(0,os.getcwd())
from coupled import assemble, Mat, tensor, sign, entropy, arb, fmpz_mat, tr
def isolate_simple(A,bits=72):
    d=A.nrows()
    assert d==48 and A.transpose()==A and tr(A)==1
    scale=2**bits
    ints=[int((x*scale).floor()) for x in A.entries()]
    poly=fmpz_mat(d,d,ints).charpoly()
    def count(x):
        coeff=[int(poly[i]) for i in range(d+1)]
        for k in range(d):
            for j in range(d-1,k-1,-1):
                coeff[j]+=coeff[j+1]*x
        signs=[n>0 for n in coeff if n]
        return sum(i!=j for i,j in zip(signs,signs[1:]))
    proposal=np.linalg.eigvalsh(np.array(ints,float).reshape(d,d)/scale)
    brackets=[]
    for i,x in enumerate(proposal):
        l,r=int(x*scale)-2**24,int(x*scale)+2**24
        assert count(l)==d-i and count(r)==d-i-1
        while r-l>1:
            mid=(l+r)//2
            if count(mid)>d-i-1:l=mid
            else:r=mid
        assert count(l)==d-i and count(r)==d-i-1 and l>d
        brackets.append((l-d,r+d))
    return brackets
H,G,M,K=assemble()
def flip(a,c):return tensor(Mat([[1,0,0],[0,a*c,0],[0,0,1]]),sign(a,c))
averages=[]
for i,h in enumerate((H,G)):
    for s in [1,-1]:
        pair=[flip(s,t) if i==0 else flip(t,s) for t in [1,-1]]
        averages.append(sum([U*h*U for U in pair],Mat(48,48)))
assert sum(averages,Mat(48,48))==4*K
spec=isolate_simple(averages[0])
# Verify isospectrality of all four by exact signed-permutation intertwiners.
from primal import T,eye
swap=tensor(eye(3),T)
for A,U in zip(averages,[eye(48),flip(-1,1),swap,flip(1,-1)*swap]):
    assert U*U.transpose()==eye(48) and A==U*averages[0]*U.transpose()
base=json.loads(Path('certificates/coupled.json').read_text())
m=[tuple(map(int,x)) for x in base['spectra'][0]]
eta=entropy(spec,72)-entropy(m,base['bits'])+1
print('48-dimensional unused-sign Holevo',eta)
assert eta>arb(1)/225
blob=json.dumps(dict(bits=72,rowSpectrum=[[str(a),str(b)] for a,b in spec],eta=str(eta)),indent=1)+'\n'
if '--write' in sys.argv:dest.write_text(blob)
assert dest.read_text()==blob
