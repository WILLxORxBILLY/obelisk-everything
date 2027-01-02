"""Independently fold the choice expression into multiplicities with labelled supports."""
import json,os
from collections import Counter
from pathlib import Path
D=Path(os.environ['OUT'])
P=Path('../discovery-exact/evidence')
def fold():
    terms=[None];roots={};ties=[];counts=Counter()
    for i,line in enumerate((D/'kernel.out').read_text().splitlines(),1):
        k,a,b=line.split();a,b=int(a),int(b);counts[k]+=1
        if k=='E':
            assert b in range(270)
            z={b:(0,a)}
        elif k=='M':
            assert b>0
            z={s:(t+b,r) for s,(t,r) in terms[a].items()}
        elif k=='S':
            z=terms[a]|terms[b]
            assert len(z)==len(terms[a])+len(terms[b])
        elif k=='C':
            z=terms[a];y=terms[b]
            assert z.keys()==y.keys()
            ties.append((i,z,y))
        else:
            assert k=='R' and a not in roots
            roots[a]=z=terms[b];assert set(z)==set(range(270))
        terms.append(z)
    return roots,ties,counts
def main():
    roots,ties,counts=fold()
    print('instructions',sum(counts.values()),dict(counts))
    diffs=Counter();output=[]
    for i,x,y in ties:
        a,b=map(lambda m:Counter(m.values()),[x,y])
        if x!=y:diffs['identities']+=1
        if a!=b:diffs['joint']+=1;output.append((i,list((a-b).items()),list((b-a).items())))
        for j in range(2):
            if Counter(v[j] for v in x.values())!=Counter(v[j] for v in y.values()):diffs['turns' if j==0 else 'exits']+=1
    print('differences',dict(diffs))
    print('examples',output[:3])
    assert not diffs['turns'] and not diffs['exits']
    actual=json.loads((P/'verified.json').read_text())
    results={}
    for f,row in roots.items():
        hist=Counter(row.values())
        v=Counter(t for t,r in row.values())
        w=Counter(r for t,r in row.values())
        assert [w[int(g)] for g in actual['counts'] if int(g)]==actual['counts'][str(f)]
        assert v==Counter({t:sum(n for b,d,n in actual['joint'][str(f)] if d==t) for t in v})
        results[f]=[[*k,n] for k,n in sorted(hist.items())]
        if 8 in v:print(f,[(s,r) for s,(t,r) in row.items() if t==8])
    if not diffs['joint']:(D/'kernel.json').write_text(json.dumps(results,separators=(',',':'))+'\n')
if __name__=='__main__':main()
