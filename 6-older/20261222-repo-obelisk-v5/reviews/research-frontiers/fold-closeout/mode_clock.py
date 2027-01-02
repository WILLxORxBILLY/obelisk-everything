"""Check a global diffusivity refit of the folded rival at the finest mesh."""
import json, math
import numpy as np
from scipy import sparse, special
import mode_holdout as m

def clock_curve(G,ex,src,det,rates):
    zs=rates*m.TIME*ex
    z=max(zs)
    order=1
    while math.log(2)+math.hypot(z,order)-z-order*math.asinh(order/z)>math.log(1e-13):
        order+=1
    coeff=2*special.ive(np.arange(order+1)[:,None],zs)
    coeff[0]/=2
    A=sparse.eye(len(src),format="csr")+G/ex
    p,v=src,A@src
    mom=np.empty(order+1)
    mom[:2]=det@p,det@v
    for k in range(2,order+1):
        p,v=v,2*(A@v)-p
        mom[k]=det@v
    return mom@coeff

if __name__=="__main__":
    h,_=m.base.load_host_source(m.base.DEFAULT_REPO)
    frozen=json.load(open("mode_frozen.json"))
    scored=json.load(open("mode_scores.json"))
    folded=h["WeightedTable"](256)
    G,r,ex,U,V=m.bases(folded)
    rates=np.geomspace(0.25,4,513)
    logstep=np.log(rates[1]/rates[0])
    # Spectral theorem gives |d^2 C/d(log a)^2| <= 4/e^2 + 1/e < 1.
    pad=logstep**2/8+1e-8
    report={}
    for label in ("Cone3D","Cone3DExactArea"):
        cs=np.array(frozen["write"])
        cs[0]-=scored["256"][label]["mass_balance_adjustment"]
        src,obs=U@cs,V@frozen["read"]
        y=clock_curve(G,ex,src/np.linalg.norm(src),obs/np.linalg.norm(obs),rates)
        assert abs(y[256]-scored["256"][label]["folded"])<1e-10
        j=np.argmin(abs(y-scored["256"][label]["cone"]))
        report[label]=dict(global_interval=[float(min(y)-pad),float(max(y)+pad)],interpolation_padding=pad,
                           closest_grid_rate=rates[j],closest_grid_response=y[j])
    print(json.dumps(report,indent=2))
