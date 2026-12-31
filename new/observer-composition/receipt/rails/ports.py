"""Simultaneous ranges at a given request over every law. Index a bus only by the phase."""
from sense import *
from collections import defaultdict
def bill(n):
    q=n*(n-2)
    slots=[defaultdict(set) for _ in range(q)]
    changed=[defaultdict(set) for _ in range(q)]
    stats=Counter();energy=Counter()
    for h,c,k,s in paths(n):
        hits=0
        for i,(u,v,z) in enumerate(struct.iter_unpack('BBB',s)):
            b=z&1;hits+=b
            a=(u<<4)|2;r=v<<4;w=r^(a*b)
            if b:changed[i][v].add(w)
            d=slots[i]
            for key,x in [('actor',a),('original',r),('mark',w),('read1',w^1 if b else 1),
                         ('read2',w^1 if b else 2),('read3',1 if b else 2),('read4',1+b),
                         ('retained',1+(b if i<k else 0))]:
                d[key].add(x)
        # w remains the actor for two reads. Its first appearance is in the mark bus.
        issued=6*q+(q-k)
        effective=5*hits+2*(q-hits)+(q-k)
        stats[issued,effective,issued-effective]+=1
        energy[issued-effective]+=1
    # If all laws have a hit with the same recipient v, the unmodified value would not occur.
    # Detect this from the joint address/answer set, not a Cartesian product of marginal sets.
    for i,d in enumerate(slots):
        assert len(d['original'])>1 or any(not (w&2) for w in d['mark'])
    stages=[{**{k:len(v) for k,v in d.items()},'attached':max([1]+[1+len(v) for v in c.values()])}
            for d,c in zip(slots,changed)]
    peak={k:max(z[k] for z in stages) for k in stages[0]}
    print('routed law',n,peak,'silent',min(energy),max(energy))
    return dict(peak=peak,stages=stages,bills=[dict(issued=a,effective=b,silent=c,laws=count) for (a,b,c),count in sorted(stats.items())])
if __name__=='__main__':
    (here/'ports.json').write_text(json.dumps({n:bill(n) for n in [4,6]},indent=2)+'\n')
