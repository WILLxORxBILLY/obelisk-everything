"""Materialize the offline exhibit strictly from checked fixtures and the saved trace."""
from coupled import assemble
from primal import X,eye,Mat,sign,tensor,product,target
from pathlib import Path
import csv,json
import numpy as np
from math import log2
def array(m):
    return np.array([[float(x) for x in row] for row in m.tolist()])
def vecs(x,y):
    return [[(int(lo)+int(hi))/2**(1+y) for lo,hi in seq] for seq in x]
def binary(p,q):
    if p<=q:return 0
    return (p*log2(p/q) if p else 0)+((1-p)*log2((1-p)/(1-q)) if p<1 else 0)
def fixture(n,delta):
    a=1-delta**.5*(2*(8/3)**n-1)
    b=(21/25)**n+delta**.5
    return 1+binary(a,b)/n
def source():
    def read(name):return json.loads(Path('certificates/'+name+'.json').read_text())
    frame=read("coupled")
    initial=read('spectra')
    mix=read("mix")
    spectra=[]
    for old in initial:
        vals=vecs(old['spectra'],old['bits'])
        if old==initial[0]: vals=[[v/2 for v in seq for _ in range(2)] for seq in vals]
        spectra.append(vals)
    one,two=[vecs(x['spectra'],mix['bits']) for x in mix['blocks']]
    spectra.append([sorted(x+y) for x,y in zip(one,two)])
    spectra.append(vecs(frame['spectra'],frame['bits']))
    spectra=[[[*reversed(seq)] for seq in group] for group in spectra]
    def S(a):return -sum(p*log2(p) for p in a)
    H,G,M,K=assemble()
    data=[]
    for a,c in product((1,-1),repeat=2):
        u=tensor(Mat([[1,0,0],[0,a*c,0],[0,0,1]]),sign(a,c))
        for i,h in enumerate([H,G]):
            code=array(2*u*h*u)
            out=array(target(i,a,c))
            assert np.linalg.norm(np.einsum('iaib->ab',code.reshape(12,4,12,4))-out)<1e-14
            data.append(dict(origin=i,a=a,c=c,code=code.round(14).tolist(),target=out.round(14).tolist()))
    for j in range(4):
        assert np.linalg.norm(np.array(data[2*j]['code'])@np.array(data[2*j+1]['code']))<1e-12
    info=[]
    for a,b in spectra:
        info.append([S(a),S(b),1+S(b)-S(a)])
    assert abs(info[-1][2]-1.270541306943873)<1e-13
    with open('data/search.csv') as f:trace=[{k:float(v) for k,v in r.items()} for r in csv.DictReader(f)]
    with open('data/spectra.csv','w') as f:
        w=csv.writer(f,lineterminator='\n')
        w.writerow(['experiment','index','M','K'])
        for title,(a,b) in zip(['compact','frame','mixture','coupled'],spectra):
            for j,(x,y) in enumerate(zip(a,b)):w.writerow([title,j+1,x,y])
    with open('data/parallel.csv','w') as f:
        w=csv.writer(f,lineterminator='\n')
        w.writerow(['width','trace_distance','proved_rate_lower_plot_value'])
        for n in range(1,41):
            for d in [0,9**(-n),1e-6,1e-12,1e-24,1e-36]:w.writerow([n,d,fixture(n,d)])
    # Prior compact upper and sequential lower, then the current exact checks.
    rates=dict(base=1.270422092220095,oldLow=1.270426537008,oldHigh=1.270586289362,classic=1.278855037293254,
               lower=[r["floor12"]/1e12 for r in read("dual")],upper=1.270541306944)
    return dict(degrees=read('degrees'),cases=data,spectra=spectra,info=info,trace=trace,rates=rates)
if __name__=='__main__':
    data=source()
    blob=json.dumps(data,separators=(',',':'),allow_nan=False)
    Path('data/experiment.json').write_text(blob+'\n')
    Path('index.html').write_text(Path('template.html').read_text().replace('__DATA__',blob))
