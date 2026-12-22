import sys, os, statistics
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import mine as M
exps=M.load(); B=M.BASEP
used=[(e,o) for e in exps for o in [M.measure(e,B)] if 'idx' in o]
bad=0; shares=[]
for e,o in used:
    r=[w for w in e['runs']['WET'] if not w['runon']][0]; x=M.clean(r['raw'])
    st=M.steps(x); 
    tops=[]
    for I,s in st[1:]:
        l=M.win(x,s,5,None)
        if len(l)>=2: tops.append((I,M.mean(l)))
    I,p=max(tops); shares.append(p/I)
    if p>=I: bad+=1
print("test-C experiments whose top-step runoff >= top rate:", bad, "of", len(used), "; top share median %.2f, >0.95: %d"%(statistics.median(shares), sum(s>0.95 for s in shares)))
# runoff exactly repeated between consecutive readings while raining
eq=tot=0
for e in exps:
    for lab in ('DRY','WET'):
        for r in e['runs'].get(lab,[]):
            x=[v for v in M.clean(r['raw']) if v[1]>0]
            for a,b in zip(x,x[1:]):
                if a[2]>0: tot+=1; eq+= a[2]==b[2]
print("consecutive positive runoff readings exactly equal: %d of %d (%.0f%%)"%(eq,tot,100*eq/tot))
# robustness: drop experiments where any used run has runoff>rain at top
print("idx without those:", statistics.median([o['idx'] for (e,o),s in zip(used,shares) if s<0.95]))
# the 74 group
g74=[o['idx'] for e,o in used if any(70<=v[1]<=78 for v in e['runs']['DRY'][0]['raw'] if v[1])]
print("idx in base 70-78 group: n=%d median %.3f"%(len(g74),statistics.median(g74)))
# index distribution
v=sorted(o['idx'] for e,o in used); print("idx quartiles %.2f %.2f %.2f, share >0.35: %d/%d, >0.7: %d"%(v[len(v)//4],statistics.median(v),v[3*len(v)//4],sum(x>0.35 for x in v),len(v),sum(x>0.7 for x in v)))
# rate-error sensitivity: what top-rate factor makes median index 0.35 / 1?
import math
for f in (0.9,0.95,1.0,1.05,1.1,1.15,1.2):
    vals=[]
    for e,o in used:
        I=o['top']; k0=o['share']; 
    # recompute via measure with scaled top rate
    pass
