"""Deterministic in-circuit noise sensitivity by backward Pauli propagation.
No samples and no backend data are used here."""
import json,sys,math
from pathlib import Path
import numpy as np
from functools import reduce
from operator import xor
from collections import Counter
# Ignore the 16 never-driven sites until the final multiplication.
def site(q): return q if q<8 else q-16
def schedule(ops):
    times=[0]*12
    ordered=[]
    for k,*args in ops:
        if k=='barrier':
            times=[max(times)]*12
            continue
        t,*w=args
        w=list(map(site,w))
        wave=max(times[i] for i in w)+(k=='ZZ')
        for i in w:times[i]=wave
        ordered.append((wave,k,t,sum(1<<i for i in w)))
    assert max(times)==9
    r=[]
    for h in range(10):
        if h:r.append(('idle',0,0))
        r.extend((op,t,mask) for layer,op,t,mask in ordered if layer==h)
    return r
ones=np.array([i.bit_count() for i in range(4096)],dtype=np.int8)
def observable(plan,tag,sites,b,two,one,lam,err):
    if tag.startswith('D'):
        z=np.arange(4096,dtype=np.int32)
        if sites==10:z=z[(z&0x900)==0]
        v=(1-2*(ones[z&(237 if tag=='D1' else 0)]%2))/len(z)
    else:
        z=np.array([0x6ed],dtype=np.int32)
        v=np.array([1.])
    x=z*0
    v=v.astype(complex)*(1-2*b)**ones[z]
    for k,t,q in plan[::-1]:
        if k=='idle':
            v*=lam**ones[x|z]
            continue
        if k!='Rz':
            v[((x|z)&q)!=0]*=(1-(4/3)*two if k=='ZZ' else 1-2*one)
        a=q if k in ('Rx','Ry') else 0
        d=q if k in ('Rz','Ry','ZZ') else 0
        idx=np.flatnonzero(ones[(x&d)^(z&a)]%2)
        if not len(idx):continue
        theta=math.pi*t+(err if k=='ZZ' and t==.25 else 0.)
        g=1j*(1j if k=='Ry' else 1)*(1-2*(ones[x[idx]&d]%2))
        w=v[idx]*g*math.sin(theta)
        co=math.cos(theta)
        if abs(co)<1e-12:
            x[idx]^=a;z[idx]^=d;v[idx]=w
        elif abs(math.sin(theta))>1e-12:
            v[idx]*=co
            x=np.r_[x,x[idx]^a];z=np.r_[z,z[idx]^d];v=np.r_[v,w]
        else:v[idx]*=co
    r=sum(v[x==0])
    assert abs(r.imag)<1e-8
    f=(1+(1-2*b)*lam**9)/2
    return float(r.real)*(f**16 if sites==28 and tag.startswith('D') else 1)
def model(plans,depth=9,b=.00048,two=.00079,one=.000025,err=0):
    mem=.0005*depth+.00007*depth**2
    lam=(1-2*mem)**(1/9)
    def sample(k,n):
        return observable(plans[k],k,n,b,two,one,lam,err)
    interference=sum(sample(t,10) for t in ['XZ','ZX','XX','ZZ'])/4
    return [sum(sample(t,n) for t in ['D0','D1'])+interference-.5 for n in [10,28]]
def main(out):
    cases=json.loads((out/'manifest.json').read_text())
    plans={m['setting']:schedule(m['native']) for m in cases.values() if m.get('variant')=='main'}
    assert np.allclose(model(plans,0,0,0,0),[1,1])
    assert np.allclose(model(plans,0,0,0,0,.09),[.5+.5*math.cos(.09)**4+math.cos(.09)**2/2-.5]*2)
    data=[]
    for d in [1,4,6,8,9,10,12,15]:
        a,b=model(plans,d)
        data.append(dict(depth=d,active=a,full=b))
        print('distributed scenario',d,round(a,5),round(b,5))
    for ang in [.02,.05,.10]:
        a,b=model(plans,9,err=ang)
        data.append(dict(depth=9,error_rad=ang,active=a,full=b))
        print('systematic half-angle offset',ang,round(a,5),round(b,5))
    (out/'distributed.json').write_text(json.dumps(data,indent=2)+'\n')
if __name__=='__main__':main(Path(sys.argv[1]))
