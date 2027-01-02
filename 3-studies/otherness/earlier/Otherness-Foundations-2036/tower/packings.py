"""Independent check of all regroupings respecting the fixed triple partition."""
import json
from collections import Counter
from itertools import combinations
from pathlib import Path
from tower import B, J
if not __debug__:raise RuntimeError('assertions required')
def mask(xs):return sum(1<<x for x in xs)
def check():
    selected=json.loads(Path(__file__).with_name('groups.json').read_text())
    groups=[frozenset(t) for line in selected for t in line]
    owner={x:i for i,t in enumerate(groups) for x in t}
    assert len(owner)==255
    assert all(set(t)=={min(t),J(min(t)),J(J(min(t)))} for t in groups)
    blocks=set()
    for i,j in combinations(range(85),2):
        if any(B(x,y) for x in groups[i] for y in groups[j]): continue
        span={x^y for x in groups[i]|{0} for y in groups[j]|{0}}
        S=tuple(sorted({owner[x] for x in span-{0}}))
        assert len(S)==5 and len(span)==16
        assert all(x^y in span and B(x,y)==0 for x in span for y in span)
        blocks.add(S)
    blocks=sorted(blocks)
    assert len(blocks)==85
    assert Counter(i for H in blocks for i in H)=={i:5 for i in range(85)}
    assert all(len(set(a)&set(b))<=1 for a,b in combinations(blocks,2))
    index={H:i for i,H in enumerate(blocks)}
    through=[[(j,mask(H)) for j,H in enumerate(blocks) if i in H] for i in range(85)]
    def partitions(left):
        if left==0:
            yield ()
            return
        least=(left&-left).bit_length()-1
        for j,m in through[least]:
            if left&m!=m: continue
            for tail in partitions(left^m):
                yield (j,)+tail
    solutions=sorted(tuple(sorted(t)) for t in partitions((1<<85)-1))
    chosen=tuple(sorted(index[tuple(range(i,i+5))] for i in range(0,85,5)))
    assert chosen in solutions and len(set(solutions))==len(solutions)==120
    assert Counter(i for sol in solutions for i in sol)=={i:24 for i in range(85)}
    # The following binary-linear maps preserve B and commute with J.
    # Check on basis vectors, then record permutations of the 85 blocks.
    perms=[]
    for w in range(1,256):
        def f(x):
            a,b=B(x,w),B(x,J(w))
            return x^(w if a^b else 0)^(J(w) if a else 0)
        E=[1<<i for i in range(8)]
        assert all(f(f(x))==x and f(J(x))==J(f(x)) for x in E)
        assert all(B(f(x),f(y))==B(x,y) for x,y in combinations(E,2))
        p=[owner[f(min(t))] for t in groups]
        assert len(set(p))==85
        perms.append([index[tuple(sorted(p[j] for j in H))] for H in blocks])
    orbit={chosen}; queue=[chosen]
    while queue:
        solution=queue.pop()
        for p in perms:
            image=tuple(sorted(p[k] for k in solution))
            if image not in orbit:
                orbit.add(image)
                queue.append(image)
    assert orbit==set(solutions)
    print('PASS 85 compatible blocks, each triple in five blocks')
    print('PASS 120 partitions, each block in 24 partitions')
    print('PASS all partitions related by maps preserving B and J')
    data={'blocks':blocks,'partitions':solutions,'selected_index':solutions.index(chosen)}
    with open('packings.json','w') as f:json.dump(data,f)
if __name__=='__main__':check()
