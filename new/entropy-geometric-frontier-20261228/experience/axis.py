"""Independent closure check of the five-shift obstruction on both installed charts."""
from itertools import combinations
from functools import reduce
from collections import Counter
import json,csv
from pathlib import Path
assert __debug__
B=[22,41,73,134,97,146,148,104]
def lin(g,x):
    return reduce(int.__xor__,(a for i,a in enumerate(g) if x>>i&1),0)
X=[int(t['X8']) for t in csv.DictReader(open('../marked/packet.csv')) if t['name']=='286']
N=range(1,256)
rows=[lin(B,x) for x in range(256)]
M=[[int((t&j).bit_count()%2) for j in range(256)] for t in rows]
def b(i,j):return M[i][j]
def close(seeds,stop=()):
    S=set(seeds)-{0}
    if not S.isdisjoint(stop):return S
    todo=list(S)
    done=[]
    while todo:
        a=todo.pop()
        for d in done:
            if M[a][d] and a^d not in S:
                u=a^d
                S.add(u)
                if u in stop:return S
                todo.append(u)
        done.append(a)
    return S
def run(G):
    w=lin(G,15)
    H={w}|{w^x for x in G}
    S=close(G)
    W=S|H|{0}
    Z={z for z in range(256) if not any(b(z,i) for i in G)}
    assert len(W)==len(Z)==16
    parts={a^z:(a,z) for a in W for z in Z}
    assert len(parts)==256
    axes=[list(ax) for ax in combinations(sorted(Z-{0}),5) if all(b(i,j) for i,j in combinations(ax,2))]
    assert len(axes)==6
    families=[]
    for ax in axes:
        K=S|{i^z for i in H for z in ax}|(Z-{0}-set(ax))
        assert close(S|{w^z for z in ax})==K==close(K)
        assert len(K)==45 and all(sum(b(x,y) for y in K)==16 for x in K)
        assert {sum(b(x,y) for y in K) for x in H}=={24}
        assert {sum(b(x,y) for y in K) for x in S}=={16}
        assert all(sum(b(i,x)*b(j,x) for x in K)==16 for i,j in combinations(H,2))
        for j in N:
            if j not in K:assert not close(K|{j},H).isdisjoint(H)
        families.append(K)
    A=axes[0][:4]
    q={lin(A,i):(i.bit_count()*(i.bit_count()-1)//2)%2 for i in range(16)}
    assert all(q[z^t]==q[z]^q[t]^b(z,t) for z in Z for t in Z)
    quadr=[{x for x,(a,z) in parts.items() if (a in S)^q[z]^b(t,z)} for t in Z]
    # Active part at the given cut (connectivity in the seed graph).
    def test(xs):
        active=set(S)
        left=set(xs)-S-{0}
        while True:
            added={i for i in left if any(b(i,j) for j in active)}
            if not added:break
            active.update(added);left-=added
        if any(active<=f for f in quadr):return 'quadratic'
        if any(active<=f for f in families):return 'five'
        return 'hit'
    for ax in axes:
        zz={w^v for v in ax}
        assert test(zz)=='five'
        assert all(test(zz-{e})=='quadratic' for e in zz)
    successes=0
    outsiders=sorted(set(N)-W)
    for x,y in combinations(outsiders,2):
        i,z=parts[x];j,t=parts[y]
        ok=z==t and ((i in S and j in H) or (i in H and j in S))
        assert (test([x,y])=='hit')==ok
        successes+=ok
    assert successes==750
    print('volume',w,'6 exceptional families. Example external seeds',sorted(w^v for v in axes[0]),'all 1260 extra singletons unlock')
    # All cyclic windows through first attainment independently checked by closure.
    results=[]
    for i in range(512):
        xs=[]
        for k in range(1,513):
            xs.append(X[(i+k-1)%512])
            t=test(xs)
            assert (t=='hit')==(not close(S|set(xs),H).isdisjoint(H))
            if t=='hit':
                results.append(k)
                break
    assert len(results)==512
    print('minimum consecutive seeds until attainability',sorted(Counter(results).items()))
    # Exceptional obstruction built entirely of actual tap values.
    for ax in axes:
        choices=[[i for i,x in enumerate(X) if x^z in H] for z in ax]
        if all(choices):break
    assert all(choices)
    ph=[m[0] for m in choices]
    actual=[X[i] for i in ph]
    assert test(actual)=='five' and len(close(S|set(actual)))==45
    print('five actual phases',ph,'give grades',actual)
    return dict(w=w,axes=axes,starts=results,phases=ph,inputs=actual,
        residual=sorted(Z),silent=sorted(H))
D=[run(d['G']) for d in json.load(open('fixtures/seeds.json'))]
Path('axis.json').write_text(json.dumps(D,separators=(',',':'))+'\n')
