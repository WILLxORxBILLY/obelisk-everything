"""Assumption-labelled projections, not hardware results."""
from pathlib import Path
import numpy as np
import json,sys,math
from score import score
def expected(b,forward=0.,reverse=0.,n=28):
    # Same absolute offsets on both axes. Inverse pulse magnitude is pi/4 + reverse.
    f,r=forward,reverse
    a=f-r
    t=math.pi/2+f+r
    m=lambda p: b+(1-2*b)*(1+math.cos(p))/2
    D=.5*(1-b)**(n-2)*(m(a)**2+m(t-math.pi/2)**2)
    D+=.5*(1-b)**(n-8)*b**6*(m(a-math.pi/2)**2+m(t)**2)
    return D+.5*(1-2*b)**8*math.cos(f)**2-.5
def forecast(depth,a=.0005,c=.00007,spam=.00048,one=.000025,two=.00079):
    mem=a*depth+c*depth**2
    b=spam+mem-2*spam*mem
    # Conservative cap for the largest K witness setting, padded to 64 driven one-qubit rotations.
    eps=64*1.5*one+15*1.25*two
    r=math.sqrt(3*math.log(200)/(2*4096))
    nominal=expected(b,n=10)
    # Range budget D0,D1 and four signed terms.
    return dict(layers=depth,b=b,full_lower=expected(b)-4*eps-r,terminal_score=nominal,score_with_gate_penalty=nominal-4*eps,
          projected_lower=nominal-4*eps-r,gate_budget=eps)
def synthetic(out,b,seed):
    rng=np.random.default_rng(seed)
    plans=json.loads((out/'manifest.json').read_text())
    dist=json.loads((out/'ideal.json').read_text())
    trials={}
    for k,m in plans.items():
        p=dist[k]
        w=rng.choice([int(x,0) for x in p],m['shots'],p=list(p.values()))
        for i in range(m['sites']):w^=(rng.random(len(w))<(b if m['kind']=='K' else .0011)).astype(int)<<i
        if m['kind']=='K':
            # Additional stress event: a random 28-bit report on 1.8% of trials.
            sel=rng.random(len(w))<.018
            w[sel]=rng.integers(0,1<<28,sel.sum())
        trials[k]={hex(x):int(n) for x,n in zip(*np.unique(w,return_counts=True))}
    report=score(plans,trials)
    return report,trials
def run(out):
    from scipy.optimize import brentq
    plans=json.loads((out/'manifest.json').read_text())
    assert all(sum(g[0] in ('Rx','Ry') for g in v['native'])<=64 and
        sum(g[0]=='ZZ' for g in v['native'])==15 for v in plans.values() if v['kind']=='K')
    assert abs(expected(0)-1)<1e-12
    assert abs(expected(0,0,-math.pi/2)-.25)<1e-10
    r=math.sqrt(3*math.log(200)/(2*4096))
    eps=forecast(1)['gate_budget']
    limit=brentq(lambda b:expected(b,n=10)-4*eps-r-9/16-.08,0,.2)
    print('b threshold at design margin',round(limit,6))
    regular=[forecast(d) for d in [1,4,6,8,9,10,12,15]]
    for v in regular:print(v['layers'],*(round(v[k],6) for k in ('b','terminal_score','projected_lower','full_lower')))
    stress=forecast(9,.0006,.00009,.00054,.000026,.00081)
    print('stress',round(stress['projected_lower'],6))
    (out/'forecast.json').write_text(json.dumps(dict(reference=regular,stress=stress,flip_limit=limit),indent=2)+'\n')
    for name,b in [('mild',.004),('nominal',forecast(9)['b']),('stressed',.022)]:
        rep,trials=synthetic(out,b,4401)
        print('synthetic',name,rep['passes_raw_screen'],round(rep['main']['lower'],5))
        assert rep['passes_raw_screen']==(name!='stressed')
        (out/f'SYNTHETIC_{name}.json').write_text(json.dumps(trials,sort_keys=True)+'\n')
        (out/f'SYNTHETIC_{name}_scores.json').write_text(json.dumps(rep,indent=2)+'\n')
        trials.pop('K_phase_XX')
        try:score(plans,trials)
        except AssertionError:pass
        else:raise AssertionError
if __name__=='__main__':run(Path(sys.argv[1]))
