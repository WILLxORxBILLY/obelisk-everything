"""Integer outer enclosures in hundredths of a millimetre for arbitrarily many passes."""
from itertools import product
import json
D=800
limit=(-120,920)
def clip(v):return min(920,max(-120,v))
def passage(v,direction,error,drift):
    if direction>0:v=max(v,D+error)
    if direction<0:v=min(v,error)
    return clip(v+drift)
def modebound(v,direction):
    # Monotone in position, active limit, hard-stop endpoints and drift.
    return tuple(passage(a,direction,42*s,16*s) for a,s in zip(v,[-1,1]))
def evaluate():
    results={}
    for x,y,t in product([0,1],repeat=3):
        a=b=limit
        result={}
        for port,d,e,n,r in [('E',-1,-1,0,0),('P',x*y,1,x*y,1),('F',0,t-1,x*y,t)]:
            a,b=modebound(a,d),modebound(b,e)
            result[port]=[a,b]
            assert all(abs(z-D*m)<=120 for v,m in [(a,n),(b,r)] for z in v)
            assert all(-120<=j<=920 for j in a+b)
        results[f'{x}{y}{t}']=result
    # A drift-only counterexample without a lower end stop on an unselected N.
    # Three 0.16 mm interval drifts per quarter. Cross half a stroke on pass nine.
    n=0
    for i in range(1,10):
        n=min(n,0)-3*16
        assert (abs(n)>400)==(i==9)
    # All error extrema for direct threshold comparisons with read allowance.
    widths={b:[] for b in (0,1)}
    for a,b,x,y in product([0,1],[0,1],[-150,150],[-150,150]):
        v=abs(a*D+x-b*D-y)
        assert int(v>400)==a^b
        widths[a^b].append(v)
    return dict(outer=results,largest_equal_mm=max(widths[0])/100,smallest_unequal_mm=min(widths[1])/100,
        without_stop_failure_pass=9)
if __name__=='__main__':print(json.dumps(evaluate(),indent=1))
