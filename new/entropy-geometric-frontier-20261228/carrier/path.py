"""Compare actual measured paths with stationary matched switches."""
from fractions import Fraction as F
from itertools import product
from pathlib import Path
import os, json, sys
if not __debug__:raise RuntimeError("assertions required")
os.chdir(Path(__file__).resolve().parent)
routes=json.load(open('atlas/routes.json'))
out={}
for h,target in [(1,'both'),(13,'c0')]:
    rows=[r for r in routes if r['H']==h and r['mode'] in (target,'independent')]
    assert len(rows)==2
    for r in rows:
        one=0
        for z in r['mixed'].values():
            a,b=z['weights']
            p=F(a,a+b)
            m=2*p-1
            u=1-m*m
            q=F(sum(z['pairs'].values()),a+b)
            assert (1-p)*u<=q<=p*u
            one+=F(a+b,r['mass'])*(abs(p*u-q)+abs((1-p)*u-q))
        assert one==F(8,343)
    record=[]
    for n in range(1,10):
        total=0
        for z in rows[0]['mixed'].values():
            a,b=z['weights']
            m=F(a-b,a+b)
            u=1-m*m
            err=0
            for word in product([1,-1],repeat=n+1):
                k=sum(x!=y for x,y in zip(word,word[1:]))
                w=u**k*(1-u)**(n-k)
                truth=w*(1+word[0]*m)/2
                sim=w*(1-m)/2+m*(sum(word)==n+1)
                err+=abs(truth-sim)/2
            assert err==m*(1-(1-u)**n)
            total+=F(a+b,r['mass'])*err
        record.append(total)
    assert record[0]==one
    o=sum(F(a-b,r['mass']) for a,b in (z['weights'] for z in r['mixed'].values()))
    c=sum(F(a+b,r['mass']) for a,b in (z['weights'] for z in r['mixed'].values()))
    assert (o,c)==[(F(13745,150528),F(5317,50176)),(F(8,91),F(4,39))][h==13]
    print('H',h,'both supports sharp at one tick',one,'all paths through 9 pass, limits',o,c)
    out['H'+str(h)]=dict(open=o,closed=c,matched=record)
target=Path('atlas/path.json')
s=json.dumps(out,default=str,indent=1)+'\n'
if '--build' in sys.argv:target.write_text(s)
assert target.read_text()==s
