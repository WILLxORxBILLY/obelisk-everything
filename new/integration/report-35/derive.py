"""Optional independent rational reconstruction from the chosen 21 squares."""
import json
from diagrams import *
import sympy as sy
from pathlib import Path
import sys
q,r=(18,18) if '--second'in sys.argv else (19,14)
suffix='18'if q==18 else ''
dest=Path('certificates/dual'+suffix+'.json')
C=sy.Matrix(np.stack([cut(q,r,k,v) for k,v in json.load(open('certificates/cuts'+suffix+'.json'))]).tolist())
piv=list(sy.Matrix(R.T).rref()[1])
assert len(piv)==91
M=C.col_join(sy.Matrix(R[piv]))
w=-M.T.inv(method="DM")[:,unit]
assert all(x>0 for x in w[:len(C.tolist())])
d=sy.ilcm(*[x.q for x in w])
out=dict(den=int(d),weights=[int(w[i]*d)for i in range(21)],repair=[[j,int(d*w[k+21])]for k,j in enumerate(piv)])
if '--write'in sys.argv:dest.write_text(json.dumps(out,indent=1)+'\n')
assert json.loads(dest.read_text())==out
print('21 exact positive weights. Denominator digits',len(str(d)))
