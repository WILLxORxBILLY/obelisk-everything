"""Single-budget bench. Keep the full vector for each change of optimal policy."""
from pathlib import Path
import sys,json
sys.path.insert(0,str(Path(__file__).resolve().parent))
from bill import *
def bounds(t,z):
    K=10**44
    def priced(v,up):
        V=tuple(int(-((-x*K)//1) if up else (x*K)//1)for x in v)
        return F(sum(dp(tuple(sorted(w.values())),V,1)[min(4*len(w),256)]
                     for w in groups(8,t).values()),512*K)
    return priced(z['lo'],False),priced(z['hi'],True)
def bench():
    # Fixed chart and worst-case slow shelf slots paid by the lease.
    # Hard cost is metered external pulses + turns + walk operations + tag comparisons.
    scores={}
    for n,rv in itertools.product(range(17),range(2)):
        z=experiment(2,0,n,revisit=rv,survival=p if rv else F(1))
        for t in (-1,0,1):
            scores[t,n,rv]=bounds(t,z)
            if t==0 and rv:
                # A strict margin for excluding one and three on any profile.
                L=z['lo'].copy();H=z['hi'].copy()
                L[1]=L[3]=0; H[1]+=F(1,10**9);H[3]+=F(1,10**9)
                assert bounds(t,dict(lo=L,hi=H))==scores[t,n,rv]
                if n<15:assert z['lo'][2]==p**8*F(729,1000)
                else:assert z['lo'][2]>p**8*F(729,1000)
    Z={}
    for label,menu in [('live','WSL'),('lift','L'),('sealed','DG'),('value','CP')]:
        rows=[]
        for i,j in itertools.product(menu,repeat=2):
            for (t,n,rv),s in scores.items():
                v=cost(i,j,t,2,n,rv)
                # The common tariff charges each of the following exactly once.
                budget=sum(v[k]for k in ['turns','writer','moves','draws','issues','tags','probes','check','tape','chart','actorBits','wireBits','xorWire','sites','signXor','archAssignments','liveAux','pools','monitor','header','pc','scalar'])
                lo,hi=[a*p**(bank(6,i)['sites']+bank(8,j)['sites']) for a in s]
                rows.append(dict(price=budget,prob=float(lo),lo=lo,hi=hi,**v))
        winners=[]
        for a in sorted(rows,key=lambda u:(u['price'],-u['lo'])):
            if not winners or a['lo']>winners[-1]['hi']:
                winners.append(a)
            else:
                w=winners[-1]
                if a['hi']>w['lo']:
                    # Equal-score schedules must have the same service or the
                    # complete four-label guarantee on every phase.
                    assert a['sites']-8*a['revisit']==w['sites']-8*w['revisit'] and (a['t']==w['t']==1 or
                        (a['t']==w['t']==0 and a['revisit']==w['revisit']==1 and max(a['n'],w['n'])<15) or
                        all(a[k]==w[k] for k in ('n','revisit','t')))
        Z[label]=winners
    return Z
if __name__=='__main__':print(json.dumps(bench(),default=str,indent=1))
