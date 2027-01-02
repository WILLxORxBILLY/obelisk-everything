"""Replay each finite assertion. Run python3 -B check.py from this directory."""
from metric import *
from collections import Counter
import json, sys
from pathlib import Path

def shell_audit(u):
    S = sector(u)
    assert len(S) == 56
    A = {x:{y for y in S if distance(x, y, u) == 1} for x in S}
    assert all(len(v) == 27 for v in A.values())
    for x in S:
        assert x^u in S and len(A[x]) == 27
        for y in S:
            d = distance(x, y, u)
            assert d == 0 or kernel(x, y, u) in (-3,-1,1)
            assert kernel(x, y^u, u) == -kernel(x, y, u)
            assert len(A[x] & A[y]) == (27,16,10,0)[d]
    # Explicit integral K^2. The output relation transports across normals.
    K = [[kernel(x,y,u) for y in S] for x in S]
    assert all(sum(a*b for a,b in zip(K[i],K[j])) == 24*K[i][j]
               for i in range(56) for j in range(56))
    assert all(sum(row) == 0 for row in K)

def pair_orbits(S, frame, u):
    todo={(x,y) for x in S for y in S}
    seen_sizes={}
    while todo:
        seed=min(todo)
        d=distance(*seed,u)
        queue=[seed]
        seen={seed}
        for x,y in queue:
            assert distance(x,y,u)==d
            for a in frame:
                pair=(T(a,x),T(a,y))
                if pair not in seen:
                    seen.add(pair)
                    queue.append(pair)
        assert d not in seen_sizes
        seen_sizes[d]=len(seen)
        todo-=seen
    assert [seen_sizes[d]for d in range(4)]==[56,1512,1512,56]
    for i in range(7):
        # Character of the omitted actor coordinate, referenced to S[0].
        bits={S[0]^choose(m,frame): m>>i&1 for m in range(128)}
        assert len({bits[x]for x in S})==2
        assert all(bits[T(a,x)]==bits[x] for x in S for j,a in enumerate(frame) if j!=i)

def role_map(g,i):
    others = [j for j in range(8) if j != i]
    A = gram(g)
    for p in permutations(others):
        r = (i, *p)
        if gram(tuple(g[a] for a in r)) == A:
            return r
    raise AssertionError('No equivalent presentation')

FRONTIER = {
    'E': [((1,0),(2,0),(4,0))],
    'U': [((1,7),(2,7),(5,0),(6,0),(7,0),(2,7),(1,7)),
          ((1,7),(2,0),(6,0),(7,0),(5,0),(1,7)),
          ((1,0),(2,0),(7,0),(5,0),(6,0))]}

def verify():
    assert len(CHARGED)==120 and len(set(duals)) == 256
    assert all(Q(x^y) == Q(x)^Q(y)^B(x,y) for x in range(256) for y in range(256))
    for u in CHARGED:
        shell_audit(u)
    print('120 abstract normals, sector 56, shells 1 27 27 1, common neighbors 27 16 10 0. K^2 = 24 K.')
    results={}
    count = work = 0
    for n,g in BANKS.items():
        assert all(Q(x) for x in g)
        assert len({choose(m,g) for m in range(256)}) == 256
        A = gram(g)
        assert all(choose(m,A) == 1<<i for i,m in enumerate(A))
        installed=installation(g)
        assert set(installed)==set(CHARGED)
        print(n,'normal installations from slot zero, positive cost histogram',
              sorted(Counter(len(w)for _,w in installed.values()).items()))
        data=[]; sizes=Counter(); expanded=Counter()
        for i,x in enumerate(g):
            u=normal(g,i)
            assert Q(u) and u==choose(A[i],g)
            assert len({choose(m,g) for m in range(256) if not m>>i&1})==128
            expected={v for v in CHARGED if v!=u and not B(v,u)}
            bank=actors(g,i)
            assert set(bank)==expected and len(bank)==63
            sizes.update(len(w) for _,w in bank.values())
            pair_orbits(sector(u),g[:i]+g[i+1:],u)
            p=role_map(g,i)
            paths=[]
            target=g[:i]+(x^u,)+g[i+1:]
            assert gram(target)==A
            for w in FRONTIER[n]:
                actual=tuple((p[j],p[k])for j,k in w)
                assert run(g,actual)==target
                c=sum(i in a for a in actual)
                assert c in range(3,6) and len(w)==2*A[i].bit_count()-c
                paths.append([c,len(w),concise(actual)])
            data.append(dict(slot=i,start=x,normal=u,antipode=x^u,frontier=paths))
            for a in sector(u):
                v=g[:i]+(a,)+g[i+1:]
                words=shortest(a,u,bank)
                assert set(words)==set(sector(u))
                for b,w in words.items():
                    path=expand(i,w)
                    assert len(w)==sum(i in e for e in path)==distance(a,b,u)
                    assert run(v,path)==g[:i]+(b,)+g[i+1:]
                    expanded[len(path)]+=1
                    work+=len(path)
                    count+=1
        results[n]=data
        print(n, '8 cuts, local positive prep length histogram', sorted(sizes.items()))
        print(n, 'slot 0 antipode witnesses (cross, total, chronological):',data[0]['frontier'])
        print(n, 'longest witness for a crossing minimum in this compiler', max(expanded), 'positive turns')
    print('Each cut has pair orbits 56 1512 1512 56. Dropping any of the seven generators leaves a nonconstant coordinate bit.')
    print(count,'ordered terminal pairs checked by actual words,',work,'individual positive turns replayed.')
    return results

if __name__=='__main__':
    path=Path(__file__).with_name('witnesses.json')
    text=json.dumps(verify(),indent=2)+'\n'
    if '--record' in sys.argv:path.write_text(text)
    assert text==path.read_text()
