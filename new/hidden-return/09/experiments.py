"""Analytical projections for the five new panels. No randomness at runtime."""
import json,sys
from fractions import Fraction as F
from pathlib import Path
from machine import save
sys.path.insert(0,str(Path('../04').resolve()))
from paths import path,matrices

read=lambda k:json.loads(Path('data',k+'.json').read_text())
paths={};demo={}
def still(key,n,p,y,caption,labels=None):
    T=len(y)-1
    paths[key]=path(labels or ['s'+str(i) for i in range(n)],p,[matrices(n,lambda i:i)]*T,y,['+1']*T,caption)

for k in ('ok','removed','slip'):
    cells=[]
    for i in range(4):
        z=1 if i<2 else -1
        a=1-2*(i%2);b=a if k=='removed' and z<0 else -a
        cells.append([z,a,b,-a,a,z*a,-z*a,z*b,-z*a])
    stats=[]
    for t in range(7):
        j=(t-(k=='slip' and t>0))%2
        before=[(cells[i],cells[i^j]) for i in range(4)]
        def miss(l,r):return F(sum(x[l]!=y[r] for x,y in before),4)
        stats.append([miss(5,6),miss(1,2),miss(3,4),F(sum(x[1]*y[7] for x,y in before),4)])
    assert stats[1]=={'ok':[0,0,0,0],'removed':[0,F(1,2),0,1],'slip':[1,1,1,0]}[k]
    key='mux/'+k;demo[key]=dict(cells=cells,stats=stats)
    paths[key]=path(['+ +','+ −','− +','− −'],[F(1,4)]*4,
        [matrices(4,lambda i:i if not j and k=='slip' else i^1) for j in range(6)],
        [[1,0,1,0]]*7,
        (['W²' if k=='slip' else 'W']+['W']*5),
        'State is (z,a). The diagnostic is positive a. Wait flips a. Failed undo inserts a second flip before the first test. Columns compare the original point to the selected delay.')
for k in ('mediated','blocked','alternating','turn'):
    key='tiny/'+k
    if k=='turn':
        r=read('cut');w=[[list(v) for v in zip(*u)] for u in r['columns']]
        w=list(map(list,zip(*w)));p=list(map(F,r['weights']))
    elif k=='blocked':
        w=[[[a,a,a]]*2 for a in (-1,1)];p=[F(1,2)]*2
    else:
        rows=read('decisions')[k]['result']['positive']
        w,p=map(list,zip(*rows));p=list(map(F,p))
    d=len(w[0])
    pairs=[[sum(q*x[i][a]*x[(i+b)%d][c] for q,x in zip(p,w))
            for a,c,b in [(0,1,1),(1,0,1),(0,1,0)]+([(0,2,0),(1,2,0)] if len(w[0][0])==3 else [])] for i in range(d)]
    assert all(a[0]==1 for a in pairs)
    demo[key]=dict(plans=w,p=p,pairs=pairs)
    still(key,len(p),p,[[int(x[i%d][0]>0) for x in w] for i in range(7)],
          'The graph retains the sampled plan index. The phase advances by one outside this projection. The diagnostic is positive A at that phase.')
for k,n in [('direct','0'),('single','5')]:
    key='cost9/'+k
    w=read('traces')[n][:9];demo[key]=w
    still(key,1,[F(1)],[[int(x['scratch'] is not None)] for x in w],
       'One fixed computation conditional on a marked phase. The diagnostic picks test or drain rows. This graph shows the selected row only. The full realization may require far more points.',['row'])
for n in [3,4,5,7]:
    key='rays/'+str(n)
    r=read('rays')['width'][n-1];a,b=r['a'],r['b']
    u=0;v=b[0];points=[]
    for j in range(r['first']+1):
        points.append([b[u],v]);u=a[u];v=a[v]
    assert all(x!=y for x,y in points[1:-1]) and points[-1][0]==points[-1][1]
    demo[key]=points
    still(key,2,[F(1,2)]*2,[[int(x==0),int(y==0)] for x,y in points],
       'An analyst chooses one of the two word families with equal weight for the demonstration. Diagnostic is endpoint zero. At a collision both final readings agree.',['late b','early b'])
for n in [2,4]:
    key='spell/'+str(n);q=2**(n-1);p=F(1,q)
    counts=[max(a[2] for a in x.values()) for x in read('histories')[str(n)]]
    demo[key]=dict(q=q,width=counts,bits=[(i-1).bit_length() for i in counts])
    paths[key]=path(['change','repeat'],[F(1),F(0)],[[[1-p,p]]*2]*9,[[0,1]]*10,['call']*9,
       'Illustrative law only. Start from a fixed nonzero point, weight successful words uniformly. After the first call one of q choices repeats the last letter. This diagnostic is a projection of a single initial draw of a ten-letter word.')
save('demo',demo);save('paths',paths)
print('New atlas paths',len(paths),'ticks',sum(len(d['Y']) for d in paths.values()))
