"""Matched controls, independent of the Arb comparisons and the main sampled history."""
from instrument import Device
import numpy as np,json

def trial(g,amp):
    d=Device(g,20270102)
    # Start from a previously written positive well, ask for a negative product.
    d.write(1,1)
    d.write(-1,1)
    before=d.s.z.tolist()
    path=[]
    fn=d.s.step
    def record(*a,**kw):
        v=fn(*a,**kw)
        path.append([*d.s.z,float(np.linalg.norm(d.s.mean))])
        return v
    d.s.step=record
    bit=d.tap(amp)
    lens=d.s.readout()
    return dict(g=g,amp=amp,initial=d.audit[0]['z'],before=before,trace=path,
                after=d.s.z.tolist(),raw_bit=bit,stats=d.stats(),
                view=[lens[k]['value'] for k in ('L2','L3','D')])

if __name__=='__main__':
    out=[trial(g,a) for g,a in [(2,4.5),(2,6),(.2,4.5),(0,4.5)]]
    assert out[0]['before'][0]<-1 and out[0]['trace'][10][0]>.1 and out[0]['after'][0]<-1
    assert out[1]['after'][0]>1
    assert out[2]['before'][0]>0
    print(json.dumps(out,indent=2,allow_nan=False))
