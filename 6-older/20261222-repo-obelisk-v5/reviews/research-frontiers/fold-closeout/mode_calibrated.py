"""Use the earlier aperture A calibration to constrain the folded model's clock."""
import json
import numpy as np
import mode_clock as clock
import mode_holdout as m

if __name__=="__main__":
    hosts,_=m.base.load_host_source(m.base.DEFAULT_REPO)
    historical=json.load(open("forecast.json"))["calibration"]
    frozen=json.load(open("mode_frozen.json"))
    score=json.load(open("mode_scores.json"))["256"]
    folded=hosts["WeightedTable"](256)
    G,r,ex,U,V=m.bases(folded)
    cal=r*m.base.aperture_vector(folded,"A")
    cal/=np.linalg.norm(cal)
    rates=np.geomspace(0.25,4,513)
    # Two separate fits would only narrow this monotone early-read outer interval.
    a=clock.clock_curve(G,ex,cal,cal,rates)
    target=historical["cone"]["256"][0]
    allowance=historical["allowance"][0]
    assert np.all(np.diff(a)<0)
    fit=(a[1:]-1e-8<=target+allowance)&(a[:-1]+1e-8>=target-allowance)
    compatible=np.flatnonzero(fit)
    i,j=compatible[0],compatible[-1]+1
    allowed=rates[i:j+1]
    fixed_example=(i+j)//2
    # Verify a two-read fit at one rate; late read via expm at n=256.
    from scipy import special, sparse
    from math import log,hypot,asinh
    rate=rates[fixed_example]
    z=ex*2*rate
    k=1
    while log(2)+hypot(z,k)-z-k*asinh(k/z)>log(1e-13): k+=1
    c=2*special.ive(np.arange(k+1),z); c[0]/=2
    A=sparse.eye(len(cal),format='csr')+G/ex
    p,v=cal, A@cal
    moment=[cal@p,cal@v]
    for t in range(2,k+1):
        p,v=v,2*(A@v)-p
        moment.append(cal@v)
    late=c@moment
    assert abs(late-historical["cone"]["256"][1])<historical["allowance"][1]
    assert abs(a[fixed_example]-target)<allowance
    report={"outer_rate_interval":[rates[i],rates[j]],"two_read_fit":{"rate":rate,"early":a[fixed_example],"late":late}}
    for label,row in score.items():
        f=np.array(frozen["write"]); f[0]-=row["mass_balance_adjustment"]
        src,det=U@f,V@frozen["read"]
        y=clock.clock_curve(G,ex,src/np.linalg.norm(src),det/np.linalg.norm(det),allowed)
        pad=np.log(rates[1]/rates[0])**2/8+1e-8
        report[label]={"folded_forecast_enclosure":[min(y)-pad,max(y)+pad],"gap_lower_bound":row["cone"]-max(y)-pad}
    print(json.dumps(report,indent=2))
