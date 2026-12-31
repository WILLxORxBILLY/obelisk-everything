"""Build interactive data from integer cut certificates; stress monitor and threshold."""
from pathlib import Path
import sys,json,itertools
sys.path.insert(0,str(Path(__file__).resolve().parent))
from bill import *
from game import audit
def monitor(r):
    # Reachability by sets avoids a word enumeration. Count all enabled transitions.
    G=geometry(r);dead=0
    for h in (0,1,3):
        for P in G['pools']:
            state={(0,0,0,0,True)}
            for k in range(r+h+1):
                for s,a,b,l,ok in state:
                    assert (s==2**r-1 and l==r%(h+1))==(ok and k==r)
                    assert a==apply(P['d'],s) and b==apply(P['c'],s)
                if k<r+h:
                    dead+=(r+1)*len(state)
                    state={(s^j,a^x,b^y,(l+1)%(h+1),bool(ok and j and not s&j))
                        for s,a,b,l,ok in state for j,x,y in [(0,0,0)]+[(1<<i,v,w)for i,(v,w)in enumerate(zip(P['d'],P['c']))]}
    return dead
def atlas():
    audit()
    Z=[]
    for age,bits,n,rv in itertools.product([2,4,6,8,10],[0,8,12],[0,1,4,16,64],[0,1]):
        d=experiment(age,bits,n,revisit=rv,survival=p if rv else F(1))
        Z.append([age,bits,n,rv,[float(x)for x in d['lo']],d['orientation'],list(map(float,d['c']))])
    W=[]
    for rv in [0,1]:
        d=experiment(2,0,16,revisit=rv,survival=p if rv else F(1))
        W.append([[allocate(r,t,d)for t in T] for r in [6,8]])
    return dict(Z=Z,W=W,transitions=[monitor(r)for r in [6,8]])
if __name__=='__main__':print(json.dumps(atlas(),separators=(',',':')))
