"""Replay the 30-swap optimum and export its exact data. Python 3.9+."""
import json
import sys
from pathlib import Path

def parity(x):
    return bin(x).count('1')%2

def rank(rows):
    pivots={}
    for row in rows:
        while row:
            i=row.bit_length()
            if i not in pivots:
                pivots[i]=row
                break
            row^=pivots[i]
    return len(pivots)

def cut(p,i):
    return ((1<<i)-1) ^ (((1<<p)-1) if i%2 else 0)

def active(v,i):
    return ((v>>(i-1))^(v>>i))&1

def build(p):
    # Token numbers and positions start at zero. A swap at i acts on i-1,i.
    s=list(range(1,p))*(p-2)
    tokens=list(range(p))
    rows=[dict(step=0,edge=None,pair=None,order=tokens[:])]
    by_edge={i:[] for i in range(1,p)}
    for step,i in enumerate(s,1):
        pair=tokens[i-1],tokens[i]
        sweep=(step-1)//(p-1)
        assert pair==(sweep,(sweep+i)%p)
        by_edge[i].append((1<<pair[0])|(1<<pair[1]))
        tokens[i-1],tokens[i]=tokens[i],tokens[i-1]
        rows.append(dict(step=step,edge=i,pair=pair,order=tokens[:]))
    cuts=[]
    for i,P in by_edge.items():
        assert len(P)==rank(P)==p-2
        h=cut(p,i)
        assert not parity(h) and [j for j in by_edge if active(h,j)]==[i]
        d=pow(i,-1,p)
        F=sorted((k*i-2)%p for k in range(1,d+1))
        assert sum(x<i for x in F)==(d*i-1)//p
        f=sum(1<<u for u in F)
        assert parity(f&h)==1 and not any(parity(f&x) for x in P)
        assert rank([h]+P)==p-1
        cuts.append(dict(edge=i,h=h,inverse=d,component=F,pairs=P))
    for i in by_edge:
        for j in range(1,i):
            assert rank(by_edge[i]+by_edge[j])==p-1
    return s,rows,cuts

def replay(p):
    steps,rows,cuts=build(p)
    even=[x for x in range(1<<p) if not parity(x)]
    results=[]
    for v in even[1:]:
        # Reconstruct observations directly, independent of the pair formula.
        # A token at position x contributes iff the probe has bit x set.
        obs=[]
        first=None
        for a in rows:
            mask=sum(1<<token for x,token in enumerate(a['order']) if v&(1<<x))
            obs.append(mask)
            if first is None and rank(obs)==p-1:
                first=a['step']
        assert first is not None
        profiles={tuple(parity(m&x) for m in obs) for x in even}
        assert len(profiles)==len(even)
        results.append(dict(mask=v,firstFullStep=first,statesSeparated=len(profiles)))
    assert max(x['firstFullStep'] for x in results)==len(steps)
    return dict(p=p,convention='edge i swaps zero-based positions i-1 and i; bit 0 first',
                steps=steps,frames=rows,cuts=cuts,probes=results)

if __name__=='__main__':
    if not __debug__: raise SystemExit('Use Python without -O')
    d=replay(7)
    print('edge list',*d['steps'])
    print('probes',len(d['probes']),'states 64, frames',len(d['frames']))
    for c in d['cuts']:
        print('edge',c['edge'],'single-cut probe',c['h'],'component',c['component'])
    print('probes first reaching full rank at the last swap',
          [a['mask'] for a in d['probes'] if a['firstFullStep']==30])
    for p in (3,5,7,11,13,17,19,23,29,31,37,41,43,47):
        s,_,_=build(p)
        print('p',p,'all single-cut and two-cut checks passed, optimal swaps',len(s))
    path=Path(__file__).with_name('schedule.json')
    result=json.dumps(d,indent=2)+'\n'
    if '--export' in sys.argv: path.write_text(result)
    assert result==path.read_text()
    print('schedule.json matches every field')
