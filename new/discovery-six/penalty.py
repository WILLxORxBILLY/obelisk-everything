"""Exact gains and performance-difference identity even when a boundary disappears."""
from pathlib import Path
from fractions import Fraction as Q
import os,json
D=Path(os.environ['OUT'])
def load(p):
    a=json.loads((p/'verified.json').read_text())
    w=json.loads((p/'study.json').read_text())
    pi={i:Q(y) for i,y in w['pi'].items()}
    g=Q(a['gain']);b={i:Q(a['bias'][i]) for i in pi}
    c={};r={};k={};e={}
    assert list(pi)==list(a['counts'])[1:] and sum(pi.values())==1 and min(pi.values())>=0
    for i in pi:
        k[i]={j:n for j,n in zip(pi,a['counts'][i],strict=True) if n}
        assert sum(k[i].values())==270
        def reward(f):return Q(sum(n*f(x,t) for x,t,n in a['joint'][i]),270)
        c[i]=reward(lambda x,t:t);r[i]=reward(lambda x,t:x);e[i]=reward(lambda x,t:t>=7)
        assert g+b[i]==c[i]+sum(n*b[j] for j,n in k[i].items())/270
        assert r[i]>=Q(23,2)
    for j in pi:assert 270*pi[j]==sum(pi[i]*k[i].get(j,0) for i in pi)
    avg=lambda v:sum(pi[i]*v[i] for i in pi)
    assert avg(c)==g
    return dict(g=g,b=b,k=k,c=c,r=r,e=e,pi=pi,reads=avg(r),tail=avg(e))
def delta(a,z):
    diff=z['g']-a['g']
    assert diff>0 and set(z['pi'])<=set(a['pi'])
    data={};direct=future=0
    for i,p in z['pi'].items():
        x=z['c'][i]-a['c'][i]
        y=sum((z['k'][i].get(j,0)-a['k'][i].get(j,0))*v for j,v in a['b'].items())/270
        assert x+y>=0
        direct+=p*x;future+=p*y
        if x or y:data[i]=[str(p*x),str(p*y),str(p*(x+y))]
    assert direct+future==diff
    return dict(gap=str(diff),direct=str(direct),future=str(future),rows=data)
def main():
    old=load(Path('../discovery-seven/evidence'))
    free=load(Path('../discovery-exact/evidence'))
    new=load(D)
    assert set(old['pi'])-set(new['pi'])==set('387 759 1212 2062 2936'.split())
    assert all(r==Q(23,2) for r in new['r'].values()) and not any(new['e'].values())
    out=dict(six=str(new['g']),seven=str(old['g']),unrestricted=str(free['g']),
        incremental=delta(old,new),cumulative=delta(free,new),
        ratio=str((new['g']-old['g'])/old['tail']),oldRate=str(old['tail']),
        operations=str(new['g']+new['reads']),readChange=str(new['reads']-old['reads']))
    print('six mean',float(new['g']),'reads',float(new['reads']),'operations',float(new['g']+new['reads']))
    for label in ['incremental','cumulative']:
        print(label,'ppm',*(float(Q(out[label][k])*10**6) for k in ['gap','direct','future']))
    print('per old event',float(Q(out['ratio'])))
    (D/'penalty.json').write_text(json.dumps(out,indent=2)+'\n')
if __name__=='__main__':main()
