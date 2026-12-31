"""Independent reachable flat recursion with forward multiplicities, and incidence rank over Q."""
from collections import defaultdict
from pathlib import Path
from sympy import Matrix
import json
def B(u,v,m):
    return sum(((u>>k)&(v>>(k^1))&1) for k in range(m))%2
def check(m):
    data=json.loads(Path(f'certificates/stream{m}.json').read_text())
    A,J,H=(data[k] for k in ['A','J','H'])
    assert set(A+J+H)==set(range(1,2**m))
    pairs=[(a,j) for a in A for j in J if B(1,a,m) and B(a^1,j,m)]
    assert sorted(map(tuple,data['pairs']))==sorted(pairs)
    # Reachability on successful paths: state x, actor span as a set.
    count=0
    for (a,j),target in zip(data['pairs'],data['sizes']):
        base={0,a,j,a^j}
        rows={(1^a^j,frozenset(base)):1}
        for _ in range(data['t']-2):
            nex=defaultdict(int)
            for (x,U),mass in rows.items():
                for y in H:
                    if B(x,y,m):
                        V=U if y in U else U.union(z^y for z in U)
                        nex[x^y,V]+=mass
            rows=nex
        total=rows[4,frozenset(range(2**m))]
        assert total==target
        count+=total
    assert count==data['restricted']
    print(m,'forward restricted count',count)
def ranks(n):
    E=json.loads(Path(f'certificates/load{n}.json').read_text())['contact']
    rows=[]
    for v in sorted(set(sum(E,[]))):
        ix=[i for i,p in enumerate(E) if v in p]
        for i in ix if len(ix)==1 else ix[:-1]:
            rows.append([int(j==i)-int(len(ix)>1 and j==ix[-1]) for j in range(n)])
    d=len(rows)
    assert Matrix(rows).rank()==n
    rank=d*d-2*(d-n)**2
    assert rank=={14:356,16:463}[n]
    print(n,'signed support ranks',n,n,'observable defect rank',rank)
if __name__=='__main__':
    for m in [4,6]:ranks(m+10);check(m)
