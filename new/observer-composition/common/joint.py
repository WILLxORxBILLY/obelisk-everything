"""A lower certificate that accounts for all 33 probes jointly."""
from schedule import *
import itertools
from boundary.audit import words,tag,pairs,audit,bits
V=[i for i in range(1,64)if not pair(i,7) and not pair(i,32)]
def group():
    G={tuple(range(64))};todo=list(G)
    while todo:
        g=todo.pop()
        for v in V:
            h=tuple(turn(v,z) for z in g)
            if h not in G:todo.append(h);G.add(h)
    return sorted(G)
def cross(f):
    a,b,s,c,l,h,t,y=words(f)
    r=[a,b,s,l,h,t]
    axis=[linear(r,m) for m in [12,62,51,39,18,3]]
    return sum(pair(u,linear(axis,v))<<i for i,(u,v)in enumerate(ORI))
def probes(g):
    return sum(pair(u,g[v])<<i for i,(u,v)in enumerate(ORI))
def encode(f):return sum((bits(tag(words(f)))[i]=='1')<<i for i in range(13)) | (cross(f)<<13)
def main():
    cls=json.load(open('boundary/counts.json'))
    G=group()
    assert len(V)==15 and len(G)==720
    assert all(g[7]==7 and g[39]==39 for g in G)
    count=Counter(probes(g) for g in G)
    target=cross(E)
    assert count[target]==1
    assert len(set(linear([7,32]+ANCHORS,i) for i in range(128)))==64
    wrong=[]
    for f in [E,U]:
        orbit={tuple(sorted(g[w]for w in f))for g in G}
        assert len(orbit)==720
        assert all(tag(words(v))==tag(words(f))for v in orbit)
        assert {v for v in orbit if cross(v)==target}=={tuple(sorted(f))}
    for j in range(6):
        g=next(d for d in G if probes(d)==(target^(1<<j)))
        o=[g[v]for v in E]
        assert encode(E)^encode(o)==1<<(j+13)
        wrong.append(o)
    # Move physical rivals through the stabilizer until all six cross
    # comparisons agree. This prevents trading more internal for fewer
    # absolute checks, or exploiting absolute bits for the internal decision.
    moved=[];missing=[]
    for k,f in cls['lower']['fixed']:
        match=next((o for g in G if cross(o:=[g[z]for z in f])==target),None)
        if match is not None:
            assert tag(words(match))==tag(words(f))
            moved.append([k,match])
        else:missing.append(f)
    G0=[tag(words(f))for f in [E,U]]
    ans,_=audit({tag(words(o)) for k,o in moved},G0,1<<pairs.index('SC'))
    print('Moved joint adversaries',len(moved),len(missing),ans,'anchor distribution',sorted(count.values()))
    assert ans['count']==13
    data=dict(probes=ORI,target=target,counts=sorted(count.items()),missing=missing,
              adversaries=moved,excluded=wrong,lower=ans['count']+6)
    Path('orientation.json').write_text(json.dumps(data,sort_keys=True,separators=(',',':'))+'\n')
if __name__=='__main__':main()
