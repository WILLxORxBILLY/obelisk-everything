# how often does each link act in a round of all ways, and how does that change beside a hole, or a place with a mass of its own? share of ways with link l = d log det(1+A) / d log g_l
import itertools, math, sys
import numpy as np
sys.dont_write_bytecode=True; sys.path.insert(0,'/tmp/claude-0/s/503938981348/scratchpad/work/ground/run498')
from LastingScan import closed
def shares(A): # for each link (i,j): A_ij times minus the entry of (1+A)^-1 turned over, both ways
    G=np.linalg.inv(np.eye(len(A))+A); return A*(G.T) # d log det / d log g = A_ij G_ji + A_ji G_ij
for L in ((10,10,10),(14,14,14)) if len(sys.argv)<2 else ((10,10,10),):
    h=tuple(x//2 for x in L); P0,A0=closed(*L); S0=shares(A0); at0={p:i for i,p in enumerate(P0)}; base=S0[0][np.nonzero(A0[0])[0][0]]*2
    P,A=closed(*L,out=(h,)); S=shares(A); at={p:i for i,p in enumerate(P)}; prof={}
    for i,j in zip(*np.nonzero(np.triu(A))):
        mid=[min(abs((a+b)/2-c) if abs(a-b)<2 else 0,99) for a,b,c in zip(P[i],P[j],h)]
        if any(abs(a-b)>1 for a,b in zip(P[i],P[j])): continue
        r=round(math.sqrt(sum(x*x for x in mid)),2); prof.setdefault(r,[]).append(2*S[i,j]/base-1)
    print(L,'a link with no hole near acts in a share',round(base,4),'of the ways (weighted). Beside a hole, change by distance:',[(r,round(float(np.mean(v)),5)) for r,v in sorted(prof.items())[:14]],flush=True)
