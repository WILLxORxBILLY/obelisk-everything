# sorted by depth, one pair: what is remembered? exact rounds x -> x0+M(x); the shares settle into a two-step cycle that depends on the start
from fractions import Fraction
import math
def cyc(x0,R=13):
    x=list(x0); out=[]
    for _ in range(R):
        x=[x0[0]+2*x[1]*x[2],x0[1]+2*x[0]*x[2],x0[2]+2*x[0]*x[1]]; s=sum(x); out.append([float(Fraction(t,s)) for t in x])
    return out[-2:]
for x0 in ([1,1,0],[2,2,0],[1,2,0],[1,1,2],[2,2,4],[3,1,1],[1,1,1],[2,2,2]): print(x0,[[round(t,4) for t in c] for c in cyc(x0)])
# is there an unequal start that ends equal by depth?
eq=[]; low=(9,)
for a in range(0,13):
    for b in range(a,13):
        for c in range(b,13):
            if (a>0)+(b>0)+(c>0)<2: continue
            p=cyc((a,b,c),11)[-1]; r=max(p)/min(p); 
            if r<1+1e-9: eq.append((a,b,c))
            elif r<low[0]: low=(r,(a,b,c))
print('one-pair starts up to 12 of each that end equal by depth:',eq,'| nearest unequal',low)
