"""Exact sensitivity to the final two ternary tag digits and parity, Python 3.9+."""
from collections import Counter
from itertools import combinations, permutations, product
from math import gcd
from pathlib import Path
import json
import sys

if not __debug__:
    raise RuntimeError("Run with assertions enabled")

SLOTS = range(33)
ROWS = range(8)
CASES = list(product(ROWS, range(9)))
AFFINE = [tuple((a*i+b)%33 for i in SLOTS)
          for a in SLOTS if gcd(a,33)==1 for b in SLOTS]
D = 3**33-1


def digits(i):
    return str(i//3)+str(i%3)


def word(i, tag):
    # Match the paired blocks in persistent-memory/precision.py. Read all four wires.
    bins = [0 if i==7 else min((i-j)%7,(j-i)%7) for j in range(7)]
    prefix = ''.join('10'+digits(k) for k in bins)+'10'
    block = prefix+digits(tag)
    block += str(sum(map(int,block))%2)
    assert len(prefix)==30 and len(block)==33
    x = int(block,3)
    assert x%2==0
    y = 9*x%D
    states, reports = set(), []
    for j in SLOTS:
        states.add(y)
        reports.append(tuple(9*(a%D)//D for a in (y,y+D//2,-y,D//2-y)))
        y = 9*y%D
    assert y==9*x%D and len(states)==33
    for j,k in enumerate(bins):
        assert reports[2*j]==(k,k+4,8-k,4-k)
    return tuple(reports)


def canonical(w):
    # Remove the arbitrary names of whole reports by order of first appearance.
    def normalize(indices):
        names = {}
        return tuple(names.setdefault(w[i],len(names)) for i in indices)
    return min(map(normalize,AFFINE))


def shapes(size):
    unseen = set(combinations(SLOTS,size))
    ans = {}
    while unseen:
        s = min(unseen)
        orbit = {tuple(sorted(p[i] for i in s)) for p in AFFINE}
        assert orbit<=unseen
        ans[s] = sorted(orbit)
        unseen -= orbit
    return ans


def vector(w, groups):
    return tuple(sum(all(w[s[0]]==w[i] for i in s[1:]) for s in orbit)
                 for orbit in groups.values())


def progression(w):
    return sum(w[i]==w[(i+d)%33]==w[(i+2*d)%33] for i in SLOTS for d in range(1,33))


def score(tags, table):
    return [table[i,t] for i,t in enumerate(tags)]


def separates_row(vectors):
    seen = {}
    for (i,t),x in vectors.items():
        if seen.setdefault(x,i)!=i:
            return False
    return True


def main():
    assert len(set(AFFINE))==660
    w = {k:word(*k) for k in CASES}
    t = {k:progression(y) for k,y in w.items()}
    assert score(ROWS,t)==[60,54,46,50,52,36,48,108]
    print("Verified 72 complete cycles and all seven four-wire pairings in each.")
    print("T by row (columns are tags 0 through 8)")
    for i in ROWS:
        print(i, [t[i,j] for j in range(9)])
    print("Original:",score(ROWS,t))
    for n,expected in [(8,{3:2,4:107,5:1903,6:9713,7:18245,8:10350}),
                       (9,{3:28,4:1064,5:16658,6:86638,7:166170,8:92322})]:
        hist = Counter(len(set(score(p,t))) for p in permutations(range(n),8))
        assert hist==expected
        print("Tags drawn without replacement from",n,"choices. Distinct T counts:",
              dict(sorted(hist.items())),"out of",sum(hist.values()))
    swaps = []
    for a,b in combinations(ROWS,2):
        tags = list(ROWS)
        tags[a],tags[b] = tags[b],tags[a]
        if len(set(score(tags,t)))<8:
            swaps.append((a,b))
    assert len(swaps)==17
    print("Swaps breaking row identification:",len(swaps),"of 28")
    for tags in [(1,0,2,3,4,5,6,7),(0,4,6,1,7,5,3,2)]:
        print("Tags",tags,"give",score(tags,t))
    assert len({canonical(y) for y in w.values()})==72
    print("Anonymous affine canonical forms: 72 distinct")
    pairs,triples = shapes(2),shapes(3)
    assert len(pairs)==3 and len(triples)==12
    groups = {**pairs,**triples}
    print("Orbit sizes:",[(s,len(g)) for s,g in groups.items()])
    vec = {k:vector(y,groups) for k,y in w.items()}
    def project(selection):
        cols = [list(groups).index(s) for s in selection]
        return {k:tuple(v[j] for j in cols) for k,v in vec.items()}
    ap = project([(0,1,2),(0,3,6),(0,11,22)])
    assert all(t[k]==2*a+2*b+6*c for k,(a,b,c) in ap.items())
    pv,tv = project(pairs),project(triples)
    assert len(set(pv.values()))==64 and pv[3,3]==pv[4,4]
    assert len(set(tv.values()))==71 and separates_row(tv) and tv[7,5]==tv[7,7]
    print("Pairs: 64 distinct. Rows 3 and 4 with original tags both give",pv[3,3])
    print("Triples: 71 distinct, separating all rows. (7,5) and (7,7) both give",tv[7,5])
    print("Pair coordinate (0,1) breaks that tie:",pv[7,5][0],pv[7,7][0])
    for n,expected in [(1,(0,0)),(2,(0,0)),(3,(68,8))]:
        selections = list(combinations(groups,n))
        vv = [project(s) for s in selections]
        counts = (sum(map(separates_row,vv)), sum(len(set(v.values()))==72 for v in vv))
        assert counts==expected
        print(n,"coordinates. Subsets identifying row, and row plus tag:",counts,"of",len(vv))
    assert separates_row(project([(0,1,2),(0,1,3),(0,1,11)]))
    three = project([(0,1),(0,1,3),(0,1,12)])
    assert len(set(three.values()))==72
    print("Three counts on {0,1}, {0,1,3}, {0,1,12}. Each row lists tags 0 through 8.")
    for i in ROWS:
        print(i,[three[i,j] for j in range(9)])
    points = [dict(row=i,tag=j,x=three[i,j][0],y=three[i,j][1],z=three[i,j][2],T=t[i,j])
              for i,j in CASES]
    path = Path(__file__).with_name('points.json')
    if sys.argv[1:]==["--write"]:
        with path.open('x') as f:
            f.write('[\n'+',\n'.join(json.dumps(p) for p in points)+'\n]\n')
    assert points==json.loads(path.read_text())
    print("All 72 distinct. Exact replay passed.")


if __name__=="__main__":
    main()
