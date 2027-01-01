"""Audit successful domains without the discovery filters."""
import sys,json,collections
from pathlib import Path
from search import read,paths,nextspace,linear,lift,space
from discover import dump
if not __debug__:raise RuntimeError('assertions required')
def expand(V,t,P):
    if not P:return dict(free=lift(V,t)[0])
    b=P[0];h=V[0]^b
    mask=lift(V,b)[0]
    a=lift([x&h for x in V],t&h)[0]
    child=expand([x&b for x in V],t&b,P[1:])
    child['free']^=a
    return dict(active=mask,free=a,child=child)
def evalterm(V,o):
    free=linear(V,o['free'])
    return free if 'child' not in o else free^(linear(V,o['active'])&evalterm(V,o['child']))
def main(folder):
    H,K,V,T,_=read()
    baseline=Path('../discovery-orbits/controller/trials.json')
    trials=json.loads((folder/'transport.json').read_text())
    assert [q['frame'] for q in trials]==[q['frame'] for q in json.loads(baseline.read_text())]
    sets=json.loads((folder/'sets.json').read_text())
    out=[]
    for i,P in sets:
        A=space(V);old=0
        for p in P:
            M=V[0];valid=True
            for e in p:
                h=M^e
                assert e&M==e and h and e
                assert any(v&M==e for v in A) and any((v^T[i])&h==0 for v in A)
                valid &= any(v&M==T[i]&h for v in A)
                M=e
            assert any((v^T[i])&M==0 for v in A)
            old+=valid
            assert evalterm(V,expand(V,T[i],p))==T[i]
        assert len(set(map(tuple,P)))==len(P)
        out.append(dict(output=i,count=len(P),old=old,first=len(set(p[0] for p in P))))
        V=V+[T[i]]
    print(out,flush=True)
    V=[255,170,204,240]
    A=space(V);D=[V];values=set(A)
    sizes=[]
    for k in [1,2]:
        D.append(nextspace(V,D[-1]))
        values={a^(b&u) for a in A for b in A for u in values}
        for t in range(256):
            P=paths(V,t,D,collections.Counter())
            assert bool(P)==(t in values)
            if t not in A and (k==1 or t not in first):
                assert P==paths(V,t,D,collections.Counter(),True)
        if k==1:first=values
        sizes.append(len(values))
    V=[65535,43690,52428,61680,65280]
    t=(V[1]&V[2])^(V[3]&V[4])
    assert not any(any((x^t)&h==0 for x in space(V)) for h in space(V) if h)
    print('reach',sizes,'four-variable parallel counterexample checked')
    dump('checked.json',dict(sets=out,cube=sizes,parallel=t))
if __name__=='__main__':main(Path(sys.argv[1]))
