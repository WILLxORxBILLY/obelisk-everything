"""Hostile finite probes. Floating output here never decides an inequality in the proof."""
import sys,itertools as it,json
from pathlib import Path
import numpy as np
sys.path.insert(0,str(Path.cwd().parent/'08'))
# Avoid name collision with the 08 attacker
import importlib.util
spec=importlib.util.spec_from_file_location('old',sys.path[0]+'/attack.py')
old=importlib.util.module_from_spec(spec)
spec.loader.exec_module(old)
rng=np.random.default_rng(47039)
def marginal(x):
    p=x/x.sum(-1,keepdims=True)
    for _ in range(100):
        w=x*(p/old.unit(p));p=w/w.sum(-1,keepdims=True)
    u=old.unit(p);R=x[:,0]/u[:,0]
    assert np.max(np.abs(u*R[:,None]-x)/x)<1e-9
    return p,R
def context():
    count=0
    for n in [4,5,6,7,9,11,13]:
        x=np.exp(rng.uniform(-10,10,(320,n)))
        x[:,:3]=np.sort(x[:,:3])[:,::-1]
        p,r=marginal(x);q,s=marginal(x[:,:3])
        assert np.all(p[:,:2]*q[:,1:]<=q[:,:2]*p[:,1:3]+1e-11)
        t=x[:,0]/s
        h=np.maximum(t,2**-.5)
        y=np.c_[s*h,s*np.sqrt(np.maximum(0,(1-h)*(1+h))),x[:,3:]]
        # Extremely polarized triples can round to a singleton.
        mask=y[:,1]>0
        assert np.all(marginal(y[mask])[1] <= r[mask]*(1+1e-10))
        count+=mask.sum()
    return int(count)
def probe():
    history={}
    for n in range(5,10):
        marks=[(i,j,k) for i,j in it.combinations(range(n),2) for k in range(n) if k!=i and k!=j]
        for m in range(1,n):
            if n==5:
                patterns=it.combinations(marks,m-1)
            else:
                patterns=([marks[i] for i in rng.integers(len(marks),size=m-1)] for _ in range(240))
            good=[]
            for pattern in patterns:
                S=[(0,1,2),*pattern]
                if any(len(set().union(*ss))<min(n,l+2) for l in range(2,m+1) for ss in it.combinations(S,l)):continue
                if min(sum(j in e for e in S) for j in range(n))+n-m<3:continue
                good.append(S)
            if not good:continue
            rows=np.zeros((len(good),m,n))
            for r,pattern in zip(rows,good):
                for t,edge in zip(r,pattern):t[list(edge)]=[3,3,1]
            N=8 if n==5 else 2
            rows=np.repeat(rows,N,axis=0)
            p=rng.gamma(.35,1.,size=(len(rows),n-m,n))
            p[::N]=1
            p/=p.sum(-1,keepdims=True)
            val=old.solve(rows,p,64 if n==5 else 26)
            assert val.max() < 4.42077862
            history[str((n,m))]=[len(good),len(rows),round(float(val.max()),7)]
    return history
def controls():
    return dict(context=context(),samples=probe())
if __name__=='__main__':print(json.dumps(controls(),indent=2))
