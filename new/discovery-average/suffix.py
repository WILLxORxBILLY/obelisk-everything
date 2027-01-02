"""Check every switch using the actual frame, supports, and four-sign decoder."""
from check import *
from fractions import Fraction as Q
import gzip
data,trees,labels=parse('opt')
roots=[k for k in trees if k]+[0]
programs=[json.loads(t) for t in gzip.open(D/'suffix.trees.gz','rt')]
change={}
for line in (D/'switches').read_text().splitlines():
    n,f,p,loss=map(int,line.split())
    assert loss>0 and (n,f) not in change
    change[n,f]=(p,loss)
a=json.loads((D/'balances.json').read_text())
def simulate(f,tree):
    counts=Counter()
    def walk(u,F,s,h,H,t,b):
        assert s and t<=5+(f==0) and b<=19
        if u is None:
            assert s.bit_count()==1 and len(h)==16 and len(H)==4
            g=L[s.bit_length()-1]
            assert len({tuple(A[x][i]^2*z for x,z in H) for i in G[g]})==16
            label=labels[tuple(sorted(x for x,z in F))]
            assert label
            counts[data[label][0]]+=1
            return b,t,1
        x=u[0]
        if x<0:
            assert -8<=x<=-1
            return walk(u[1],step(F,-1-x),s,h,H,t+1,b)
        assert x in dict(F) and x not in h
        p=hits[x]&s
        B0,T0,N0=walk(u[2],F,p,grow(h,x),H+[(x,dict(F)[x])],t,b+1)
        if p==s:
            assert u[1] is None
            return B0,T0,N0
        B1,T1,N1=walk(u[1],F,s^p,h,H,t,b+1)
        return B0+B1,T0+T1,N0+N1
    b,t,l=walk(tree,[(x,0) for x in data[f][2]],allS,empty,[],0,0)
    assert b==3105 and l==270
    return t,[counts[r] for r in roots[:-1]]
stationary={f:simulate(f,trees[f]) for f in trees}
active={(f,p):simulate(f,programs[p]) for (n,f),(p,loss) in change.items() if n==min(k for k,g in change if g==f and change[k,g][0]==p)}
assert len(active)==len(programs)
def result(row):
    c,m=row
    return c*unit+sum(a*b for a,b in zip(m,bias))
unit=1;bias=[0]*35
gap=Q((D/'batch.log').read_text().splitlines()[0].split()[-1])
def span():
    e=[Q(x,unit)-Q(a['bias'][str(f)]) for f,x in zip(roots,bias)]
    return max(e)-min(e)
finite=(D/'finite').read_text().splitlines()
assert max(n for n,f in change)==42
for k,line in enumerate(finite,1):
    n,*values=map(int,line.split())
    assert n==k and len(values)==36 and span()>=gap
    for f,v in zip(roots,values):
        loss=result(stationary[f])-v
        if (n,f) in change:
            p,z=change[n,f]
            assert loss==z and result(active[f,p])==v
        else:assert loss==0
    bias=[v-values[0] for v in values[:-1]]
    unit*=270
assert span()<gap
other=D/'horizons'
if other.exists():
    trial=other.read_text().splitlines()
    assert len(trial)==len(finite)
    for x,y in zip(trial,finite):assert x.split()==y.split()[:-1]
    print('independent warm comparisons',35*len(trial))
print('trees',len(active),'signed cases',4320*len(active),'switches',len(change),'horizon',len(finite)+1)
print('span',float(span()),'radius',float(gap),'last replacement',float(Q(change[42,1][1],270**42)))
