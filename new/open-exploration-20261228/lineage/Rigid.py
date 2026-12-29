"""Track an unmarked inclusion between two rigid comparison tables."""
from itertools import combinations, permutations
import json, os, subprocess
from Constraints import rank, triangles, feasible

E=[sum(1<<int(i) for i in a) for a in '01 02 03 24 15 56 05 04 06 34 25 12'.split()]


def matrix(edges):
    return [[(x&y).bit_count()%2 for y in edges] for x in edges]


def rows(M):
    return [sum(t<<i for i,t in enumerate(row)) for row in M]


def labels(M):
    degree=list(map(sum,M))
    return [(d,tuple(sorted(r for r,c in zip(degree,row) if c)))
            for d,row in zip(degree,M)]


def check_native():
    result=json.loads(subprocess.check_output([os.environ['B'],'run','Rigid.obl']))['payload']['result']
    assert result['all_satisfied']
    v=result['values']
    assert v['first']==v['second']==matrix(E)
    assert matrix(E[:6])==matrix(E[6:])
    for e in (E[:6],E):
        M=matrix(e)
        assert len(set(labels(M)))==len(M)
        assert rank(rows(M))==6
        print('rigid',len(e),'positions, distinct signatures',len(set(labels(M))))
    print('all 144 named comparisons agree')


def small():
    for n in range(2,6):
        edges=list(combinations(range(n),2))
        action=[[edges.index(tuple(sorted((p[i],p[j])))) for i,j in edges]
                for p in permutations(range(n)) if p!=tuple(range(n))]
        for m in range(1<<len(edges)):
            assert any(all(((m>>i)^(m>>j))&1==0 for i,j in enumerate(p)) for p in action)
    print('no rigid comparison table of size 2 through 5')


def embeddings():
    initial=matrix(E[:6])
    names=labels(initial)
    ok=feasible(12,triangles(rows(matrix(E))))
    matches=[]
    for sub in combinations(range(12),6):
        keys=labels(matrix([E[i] for i in sub]))
        if set(keys)!=set(names): continue
        where=tuple(sub[keys.index(key)] for key in names)
        if matrix([E[i] for i in where])!=initial: continue
        if ok[4095^sum(1<<i for i in sub)]:matches.append(where)
    assert tuple(range(6)) in matches and tuple(range(6,12)) in matches
    assert len(matches)==68
    def f(x):return x&1
    connector=[i for i,x in enumerate(E) if f(x)]
    assert connector==[0,1,2,6,7,8]
    sub=[w for w in matches if [i for i,j in enumerate(w) if f(E[j])]==[0,1,2]]
    assert len(sub)==36
    assert sum(not set(w)&set(v) for w,v in combinations(matches,2))==2
    print('initial embeddings',len(matches),'respecting connector roles',len(sub))
    print('complementary pairs',sum(not set(w)&set(v) for w,v in combinations(matches,2)))
    return sub


def linked(k,matches):
    # Connect blocks via the complement of a three-armed tree.
    tree={(0,1),(0,2),(2,3),(0,4)}|{(i,i+1) for i in range(4,k-1)}
    def joined(i,j):return i!=j and (min(i,j),max(i,j)) not in tree
    def M(W):
        def hit(x):return x&1
        return [[(x&y).bit_count()%2 if i==j else int(joined(i,j))*hit(x)*hit(y)
                 for j,V in enumerate(W) for y in V] for i,U in enumerate(W) for x in U]
    base=M([E[:6]]*k)
    end=M([E]*k)
    assert rank(rows(base))==rank(rows(end))==6*k
    assert base==M([E[6:]]*k)
    assert base==M([[E[j] for j in matches[i%len(matches)]] for i in range(k)])
    # No available cross-block triangle.
    out=rows(end)
    known=set(out)
    assert all(out[i]^out[j] not in known for i,j in combinations(range(len(out)),2)
               if i//12!=j//12)
    for r,B in ((6,base),(12,end)):
        high=[i for i,row in enumerate(B) if sum(row)>8]
        assert [i%r for i in high]==([0,1,2] if r==6 else [0,1,2,6,7,8])*k
        def hood(i):return tuple(j for j in high if i==j or B[i][j])
        assert all((hood(i)==hood(j))==(i//r==j//r) for i,j in combinations(high,2))
    print('connected blocks',k,'ranks',rank(rows(base)),rank(rows(end)))


if __name__=='__main__':
    check_native()
    small()
    matches=embeddings()
    for k in (7,8,13):linked(k,matches)
