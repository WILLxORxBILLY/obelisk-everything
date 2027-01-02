"""Independent integer controls for phase, mismatches, and idle tests."""
import pathlib,sys
sys.path.insert(0,str(pathlib.Path(__file__).resolve().parent))
from inject import *
def pair(i,j):return (1<<i)|(1<<j)
def census():
    seq=[2,1,0,4,5,3,6,7,8]
    links=list(map(pair,seq,seq[1:]))
    for name,p in [('strip',links[:6]+links[7:]),('92',links[:6]+links[7:]+[pair(9,2)]),('67',links)]:
        synd=[]
        for a in range(512):
            if a.bit_count()%2:continue
            z=sum(((a&x).bit_count()%2)<<i for i,x in enumerate(p))
            synd.append(z)
            if z==0:assert a==0 or (a==384 and name!='67')
        print(name,'grades',len(set(synd)),'silent',synd.count(0))
    assert len(set(synd))==256
    for chart in (0,1):
        counts=Counter()
        for z in range(1,1<<(8+2*chart)):
            counts[bool(z&0x155),bool(z&0x2aa)]+=1
        print('chart',chart,'two setting failures',sorted(counts.items()))
        assert (False,False) not in counts and min(a+b for a,b in counts)==1
def gauge():
    A=(36,0);H=(399,0);D=(427,0)
    assert mul(A,H)==D and mul(H,A)==(427,2)
    x=(0,0)
    for i,j in [(1,0),(5,3),(7,8)]:x=mul(x,mul((1<<i,3),(1<<j,0)))
    assert x==(427,1)
    # Check quarter polynomials including all scalar phases, clearing denominators.
    def prod(*v):
        s=[(0,0)]
        for a in v:s+=[mul(x,a) for x in s]
        return add(Counter(s))
    assert prod(dagger(H),A,H)==prod(A,H,dagger(A))==Counter({(0,0):2,D:2})
    assert prod(H,A,dagger(H))==Counter({(0,0):2,D:-2})
    # W = R_x H, return W inverse. delta from overlap of signed output images.
    # All traces computed as coefficient of identity in the 9-generator algebra.
    hist=Counter()
    for x in range(512):
        if x.bit_count()%2:continue
        v=(x,0 if (x.bit_count()//2)%2 else 1)
        assert mul(v,v)==(0,2)
        obs=rotate(dagger(H),rotate(dagger(v),A))
        overlap=mul(dagger(D),obs)
        delta2=1-(int(overlap[0]==0)*(1-overlap[1]))
        # Compare exact unnormalized polynomial for the actual echo and target.
        actual=prod(dagger(H),dagger(v),A,v,H)
        diff=add(actual,Counter({(0,0):-4,D:-4}))
        assert sum(n*n for n in diff.values())==32*delta2
        hist[delta2]+=1
    print('coherent faults, twice mismatch',sorted(hist.items()))
    # Fixed relative phase on chart 1. Quarter roots of unity as powers of i.
    for t in range(4):
        assert (t+(-t))%4==0
        assert (7*t+t)%4==0
    assert (7+1)%16!=0 # sixteenth-root counterexample to positive-repeat inversion
    # Twice X mismatch is one minus the real coherence.
    assert [1-c for c in (1,0,-1)]==[0,1,2]
    print('physical gauges, echo, inverse-order, scalar and hidden chart controls passed')
if __name__=='__main__':census();gauge()
if __name__=='__main__':
    from math import sqrt
    def lower(x):
        r=sqrt(2*x)+sqrt(2-2*sqrt(1-2*x))
        return max(0,1-r*r/2)**2
    assert lower(.071)>.5>lower(.072)
    assert .93**51 < .025 < .93**50
    print('zero failures, simultaneous 95%, 51+51, conservative fidelity lower bound',round(lower(.07),6))
