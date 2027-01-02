"""Embed the previously checked chart, all words and rounded Z for display only."""
from solver import *
import base64,gzip
read=lambda p:json.loads(Path(p).read_text())
m,ids,meta,den=allrows()
grid,Y=certificate(m,ids,den)
# Scaled integer coordinates of M0 transpose y for the display.
Z=(Y.T@grid)
assert abs(Z).max()<2**55
z=np.rint((Z[:,:1225]+Z[:,1225:]).astype(float)*10000/2**49).astype(int)
E0=m[0,1225:].reshape(35,35)
inputs=dict(lift=K,carrier=read('../30/data/carrier.json'),s=read('data/lift.json'),
            words=read('data/words.json'),rays=read('data/rays.json'),skew=E0.tolist(),motion=[gates[i].tolist()for i in L],
            Z=z.tolist(),display='Z from M0 and rounded solve, real plus imaginary skew, units 1/10000, display only.')
s=Path('viewer.html').read_text()
old=gzip.compress(Path('../30/atlas/index.html').read_bytes(),compresslevel=9,mtime=0)
for token,data in [('DATA',json.dumps(inputs,separators=(',',':'))),('PREV',base64.b64encode(old).decode())]:
    assert s.count('/*'+token+'*/')==1
    s=s.replace('/*'+token+'*/',data)
Path('atlas/index.html').write_text(s)
