"""Replay both continuations from each state of the existing 00 orbit."""
from pathlib import Path
import sys,json,itertools
here=Path(__file__).resolve().parent
sys.path.insert(0,str(here.parent/'closure'))
from audit import replay,advance,p,past,trial,name,qs
from verify import test as pair,turn,A,B,C
assert __debug__
cycle=[tuple(row[:2]) for row in replay(0,0)]
def apply(s,t):
    x,y=s
    v,r=advance(y,p[x])
    u,l=advance(x,p[v] if t=='R' else p[y])
    assert past[x]==past[u] and past[y]==past[v]
    return u,v
def trajectory(s,w):
    result=[s]
    for t in w:
        s=apply(s,t)
        result.append(s)
    return result
def bits(s):return ''.join(format(x,'06b') for x in s)
def nch(s):return cycle.index(s) if s in cycle else '+'.join(map(name,s))
def sense(s):return pair(s[0],B^C)
def contrast(s,t):return sense(s)^sense(t)
def panel(w):return [trajectory(s,w)[-1] for s in cycle]
def collisions(v):
    return {(x,y) for x,y in itertools.combinations(range(10),2) if v[x]==v[y]}
def cases():
    # Every nonzero pair admits a relabeling exchanging its endpoints.
    # Check that every turn preserves every comparison.
    for q,x,y in itertools.product(range(64),repeat=3):
        assert pair(turn(q,x),turn(q,y))==pair(x,y)
    print('All 262144 isometry identities passed.')
    for n in range(1,4):
        records={}
        for word in itertools.product('SR',repeat=n):
            w=''.join(word)
            v=panel(w)
            c=collisions(v)
            records[w]=c
            print(w,'distinct',len(set(v)),'collisions',sorted(c))
        if n<3:
            for c,d in itertools.combinations(records.values(),2):
                assert not any(set(x)&set(y) for x in c-d for y in d-c)
    assert records['SSR']=={(5,7)} and records['RSS']=={(7,9)}
    assert all(past[x]==past[y]==0 for x,y in cycle)
    evidence={};timelines={}
    for w in ('SSS','SSR','RSS'):
        timelines[w]=[]
        for k,z in enumerate(cycle):
            path=trajectory(z,w)
            timelines[w].append([[nch(s),*map(name,s),sense(s)] for s in path])
            if k in [5,7,9]:print(w,k,'trace',list(map(nch,path)),'probe',list(map(sense,path)))
    for w in ('SSR','RSS'):
        v=panel(w)
        for k in (5,9):
            keep=v[7]!=v[k]
            assert keep==bool(contrast(v[7],v[k]))
            assert keep==(contrast(cycle[7],cycle[k])==int(w=='RSS'))
            tag=w+str(k)
            evidence[tag]=trial(tag,[(bits(v[7]),0),(bits(v[k]),1)],'recovers' if keep else 'collision')
    # Both complete simulated paths of the designated state are held fixed.
    full=''.join(bits(z) for w in ('SSR','RSS') for z in trajectory(cycle[7],w))
    evidence['self']=trial('self forecasts',[(full,1),(full,0)],'collision')
    evidence['contrast']=trial('one context bit',[(str(contrast(cycle[7],cycle[k])),int(k==5)) for k in (5,9)],'recovers')
    policies=[]
    for choices in itertools.product(['SSR','RSS'],repeat=2):
        if all(panel(w)[7]!=panel(w)[k] for k,w in zip((5,9),choices)):
            policies.append(choices)
    assert policies==[('RSS','SSR')]
    print('Unique policy in context order (5,9)',policies)
    print('All pairs of initial states on this orbit survive SSS.')
    assert len(set(panel('SSS')))==10
    (here/'recovery.json').write_text(json.dumps(evidence,indent=2)+'\n')
    (here/'paths.js').write_text('const paths='+json.dumps(timelines,separators=(',',':'))+';\n')
if __name__=='__main__':cases()
