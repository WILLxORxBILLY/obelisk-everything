"""Stress the dispatch bound on large feedback kernels and real factored interfaces."""
import sys, json
from dispatch import dispatch
from boundary import guards

def shock(n):
    # Two internal slots per type, conflicting arrivals within two steps.
    # Externally inject one 96-bit cohort, on the destination's letter 0.
    g=dict(name="shock",widths=[0]*n+[96],edges=[[0,n,0]])
    for i in range(n):
        g['edges']+=[[0,i,(i+1)%n],[1,i,i]]
    return g

def main(exe):
    for g in [shock(12),shock(64),guards(3,0),guards(7,0)]:
        for goal,limit in [(1,0),(1,64),(0,200)]:
            x=dispatch(exe,g,goal,limit)
            if g['name']=='shock':
                assert x['exact_budget']==4*(len(g['widths'])-1)
            if goal==0:
                assert x['allocation']['equal']
            a=x.pop('allocation')
            print(json.dumps(dict(**x,lower=a['lower_bits'],upper=a['bits']),separators=(',',':')))
if __name__=='__main__':
    main(sys.argv[1])
