"""Display data. All exact checks are independent of the rounded projections."""
from chart import *
from one import projection
import gzip,base64
read=lambda p:json.loads(Path(p).read_text())
z=(t+1j*np.sqrt(15)*u)/np.sqrt(2160)
W=(R/108-np.outer(z,z.conj()))*np.sqrt(135/49)
T,J,h=projection()
F0=T.astype(float)/float(h)+1j*np.sqrt(15)*J.astype(float)/float(h)
cal=read('data/calibration.json')
K=np.array(cal['calibrated'])[:,0].sum(2)
q0=np.array([2,223,225])/450
def gate(V,a,phase):
    v=per[a];y=V[v];Y=y-z[:,None]*(z.conj()@y)
    x=(z[v]-.4*z)/np.sqrt(.84)
    return Y+(.4+phase)*x[:,None]*(x.conj()@V)
def joint(V):
    p=abs(F0@V)**2
    return q0+(p.T@(K-q0))
def test(Y,X):
    return .5*abs(joint(Y)-joint(X)).sum(1)
def record():
    best=-1
    for a in L:
        Y=gate(W,a,1)
        assert test(Y,W[:,per[a]]).max()<1.e-10
        for b in L:
            D=test(gate(Y,b,1),W[:,per[b][per[a]]])
            j=D.argmax()
            if D[j]>best:best=float(D[j]);sample=[E[j],a,b]
    assert best>1.e-4
    print('Display control at phase zero, second-turn TV',sample,best)
    pack=lambda z:[z.real.round(13).tolist(),z.imag.round(13).tolist()]
    inp=dict(lift=read('../30/data/lift.json'),carrier=read('../30/data/carrier.json'),sample=sample,
             Q=pack(W),Z=pack(z),screen=pack(F0),per={k:v.tolist()for k,v in per.items()},
             tables=cal['calibrated'],balance=read('data/balance.json'),ranks=read('data/generic.json'),
             escape=read('data/escape.json'),pencils=read('data/pencil.json'))
    f=Path("viewer.html").read_text()
    old=gzip.compress(Path('../31/atlas/index.html').read_bytes(),compresslevel=9,mtime=0)
    for tag,s in [('DATA',json.dumps(inp,separators=(',',':'))),('PREV',base64.b64encode(old).decode())]:
        assert f.count('/*'+tag+'*/')==1
        f=f.replace('/*'+tag+'*/',s)
    Path('atlas/index.html').write_text(f)
if __name__=='__main__':record()
