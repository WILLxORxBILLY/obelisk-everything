"""Rational price difference and two independent stationary accounting identities."""
import json,os
from fractions import Fraction as Q
from pathlib import Path
d=Path(os.environ['OUT'])
def read(p):
    z=json.loads((p/'verified.json').read_text())
    pi={int(i):Q(v) for i,v in json.loads((p/'study.json').read_text())['pi'].items()}
    g=Q(z['gain']);b={i:Q(z['bias'][str(i)]) for i in pi}
    assert sum(pi.values())==1 and min(pi.values())>=0
    rows={};t={};e={}
    assert list(pi)==list(map(int,list(z['counts'])[1:]))
    for i in pi:
        rows[i]=dict(zip(pi,z['counts'][str(i)]));v=z['joint'][str(i)]
        t[i]=sum(j*n for r,j,n in v);e[i]=sum(n for r,j,n in v if j>=8)
        assert sum(rows[i].values())==270
        assert 270*(g+b[i])==t[i]+sum(b[j]*n for j,n in rows[i].items())
    for j in pi:assert sum(pi[i]*rows[i][j] for i in pi)==270*pi[j]
    return g,pi,b,rows,t,e
old=read(Path('../discovery-exact/evidence'));new=read(d)
gain=old[0];price=new[0]-gain
rate=sum(old[1][i]*n for i,n in old[-1].items())/270
assert price>0 and rate>0 and not any(new[-1].values())
out={'old':str(gain),'seven':str(new[0]),'penalty':str(price),'removed':str(rate),'ratio':str(price/rate)}
print('new',float(new[0]),'penalty',float(price),'per million',float(price*10**6),'per event',float(price/rate))
for name,pi,b in [('oldMass',old[1],new[2]),('newMass',new[1],old[2])]:
    data={};immediate=future=0
    for i in pi:
        diff={j:new[3][i][j]-old[3][i][j] for j in pi if new[3][i][j]!=old[3][i][j]}
        t=new[4][i]-old[4][i]
        if not (diff or t):continue
        a=pi[i]*t/270;z=pi[i]*sum(b[j]*n for j,n in diff.items())/270
        immediate+=a;future+=z
        data[i]=dict(exit=diff,turns=t,direct=str(a),future=str(z),total=str(a+z))
        print(name,i,'turn delta',t,'exits',diff,'ppm',float((a+z)*10**6))
    assert immediate+future==price and immediate<0
    print('immediate and future ppm',float(immediate*10**6),float(future*10**6))
    out[name]=dict(rows=data,direct=str(immediate),future=str(future))
(d/'penalty.json').write_text(json.dumps(out,indent=2)+'\n')
