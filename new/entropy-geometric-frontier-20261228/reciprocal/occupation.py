"""Exact renewal checks on the real packet distributions. Float samples for plotting."""
from fractions import Fraction as Q
from pathlib import Path
import os,json,math
if not __debug__:raise RuntimeError('Assertions required')
os.chdir(Path(__file__).resolve().parent/'atlas')
data=json.loads(Path('source.json').read_text())
blocks=[]
for row in data['laws']:
    p=list(map(Q,row['p']))
    g=data['groups']
    rate=sum(a*x*x for a,x in zip(g,p))
    wait=sum(a*x/Q(y) for a,x,y in zip(g,p,row['s']))
    assert wait==(294 if row['pivot'] else 302)
    diff=rate*wait-1
    assert diff==294*sum(a*(x-Q(1,294))**2 for a,x in zip(g,p))+rate*(wait-294)
    assert (diff<=0)==(row['key']=='opt')
    blocks.append(dict(law=row['key'],startHit=rate,serviceWait=wait,gap=diff))
    print(row['key'],'hit',rate,'service wait',wait,'gap',diff)
curves={}
for idle in (False,True):
    g=[269,17,16 if idle else 8]
    n=sum(g)
    p=list(map(Q,data['laws'][2]['p']))
    if idle:p[2]/=2
    w=[[int(i==j)*(1-x)+x*y*g[j] for j,y in enumerate(p)] for i,x in enumerate(p)]
    assert all(sum(row)==1 for row in w)
    for i in range(3):
        for j in range(3):
            assert w[i][j]*g[i]==w[j][i]*g[j]
    assert sum(a*x for a,x in zip(g,p))==1 and all(k>1 for k in g)
    u=[Q(k,n) for k in g]
    assert [sum(u[i]*w[i][j] for i in range(3)) for j in range(3)]==u
    r=1-min(p)
    v=[float(x*a) for x,a in zip(p,g)]
    m=[list(map(float,row)) for row in w]
    out=[]
    for t in range(1601):
        assert abs(sum(v)-1)<1e-12
        err=math.sqrt(sum((v[j]-float(u[j]))**2/g[j] for j in range(3)))
        if not t:e0=err
        assert err<=float(r)**t*e0+1e-14
        out.append(v[2])
        v=[sum(v[i]*m[i][j] for i in range(3)) for j in range(3)]
    curves['idleReply' if idle else 'hit']=dict(cells=n,mean=n,limit=u[-1],
        sharpFactor=r,groupTransition=w,activeFloat=out)
    print(n,'cells. Sharp factor',r,'limit',u[-1])
assert 1-min(map(Q,data['laws'][2]['p']))==Q(132977,133424)
Path('occupation.json').write_text(json.dumps(dict(blocks=blocks,curves=curves),default=str,indent=1)+'\n')
print('PASS')
