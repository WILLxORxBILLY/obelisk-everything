"""Rebuild W(3,4) directly over four elements. Optional argument is packings.json."""
import itertools,json,sys
from collections import Counter
from pathlib import Path
if not __debug__:raise RuntimeError("run with assertions enabled")
Q=range(4)
# coefficient order 1, omega with omega^2=omega+1
M=((0,0,0,0),(0,1,2,3),(0,2,3,1),(0,3,1,2))
def V(x):
    return tuple(((x>>i)&1)|(((x>>(i+2))&1)<<1) for i in (0,4,1,5))
coord=[V(x) for x in range(256)]
inv={v:x for x,v in enumerate(coord)}
def scale(a,x):return inv[tuple(M[a][z] for z in coord[x])]
def D(x,y):
    a,b,c,d=coord[x];e,f,g,h=coord[y]
    return M[a][g]^M[b][h]^M[c][e]^M[d][f]
def pair(x,y):
    return sum((x>>i&1)*(y>>(i^1)&1) for i in range(8))%2
def span(x):return tuple(sorted(scale(a,x) for a in (1,2,3)))
def run():
    assert all((D(x,y)&1)==pair(x,y) for x in range(256) for y in range(256))
    points=sorted(set(span(x) for x in range(1,256)))
    pid={t:i for i,t in enumerate(points)}
    assert len(points)==85
    lines=set()
    for i,j in itertools.combinations(range(85),2):
        x=points[i][0];y=points[j][0]
        if D(x,y):continue
        line=frozenset([j]+[pid[span(x^scale(t,y))] for t in Q])
        assert len(line)==5
        lines.add(line)
    lines=sorted(lines,key=lambda s:tuple(sorted(s)))
    assert len(lines)==85
    through=[[i for i,L in enumerate(lines) if p in L] for p in range(85)]
    assert all(len(row)==5 for row in through)
    def covers(remaining):
        if not remaining:
            yield frozenset()
            return
        for i in through[min(remaining)]:
            if lines[i]<=remaining:
                for cover in covers(remaining-lines[i]):
                    yield cover|{i}
    parts=list(covers(frozenset(range(85))))
    assert len(parts)==len(set(parts))==120
    assert all(len(p)==17 for p in parts)
    assert all(sum(i in p for p in parts)==24 for i in range(85))
    counts=Counter()
    for i,j in itertools.combinations(range(85),2):
        k=sum(i in p and j in p for p in parts)
        assert k==(0 if lines[i]&lines[j] else 6)
        counts[k]+=1
    assert counts=={0:850,6:2720}
    assert all(Counter(len(p&q) for q in parts if p!=q)=={1:51,5:68} for p in parts)
    hist=Counter(len(p&q) for p,q in itertools.combinations(parts,2))
    assert hist=={1:3060,5:4080}
    print('PASS all 65536 binary trace checks, 85 points and 85 lines, 120 partitions')
    print('pairs of lines by number of completions',dict(counts))
    print('unordered pairs of partitions by intersection',dict(hist))
    # Check the graph formulas for the standard horizontal and vertical.
    fams=[]
    for A,C in itertools.product(Q,repeat=2):
        if any(M[t][t]^M[C][t]^A==0 for t in Q):continue
        sub=[]
        for a,b in itertools.product(Q,repeat=2):
            f=M[A][a]^M[C][b]
            L=frozenset(pid[span(inv[(x,y,M[a][x]^M[b][y],M[b][x]^M[f][y])])]
                        for x,y in itertools.product(Q,repeat=2) if x or y)
            sub.append(lines.index(L))
        vertical=lines.index(frozenset(i for i,p in enumerate(points)
                             if coord[p[0]][:2]==(0,0)))
        s=frozenset(sub+[vertical]);assert s in parts
        fams.append(s)
    assert len(set(fams))==6
    print('PASS the six irreducible quadratics give six distinct completions')
    if len(sys.argv)>1:
        source=Path(sys.argv[1])
        atlas=json.loads(source.read_text())
        oldpoints=[tuple(sorted(t)) for row in json.loads(source.with_name('groups.json').read_text()) for t in row]
        cross=[lines.index(frozenset(pid[oldpoints[i]] for i in L)) for L in atlas['blocks']]
        assert {frozenset(cross[j] for j in p) for p in atlas['partitions']}==set(parts)
        print('PASS direct four-element reconstruction agrees with all saved partitions')
if __name__=='__main__':run()
