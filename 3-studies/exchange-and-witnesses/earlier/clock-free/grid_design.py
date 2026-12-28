"""Choose synchronized probes by maximizing newly joined components.
Input design uses the known experimental model. The readout in verify.py
uses unlabeled partitions alone and is independent of this script.
"""
from random import Random
from itertools import combinations
import json
from pathlib import Path

D = (3**33-1)//2
pairs = list(combinations(range(33),2))

def record(a):
    return [18*(a*pow(9,t,D) % D)//D for t in range(33)]

def search():
    rng = Random(9953)
    labels = [list(range(36)) for _ in pairs]
    left = 36*528 - 33*(6+2+14)
    starts = []
    while left:
        best = 0
        for _ in range(1024 if left>100 else 8192):
            a = rng.randrange(1,D)
            row = record(a)
            gain = sum(j[row[t]]!=j[18+row[s]] for j,(t,s) in zip(labels,pairs))
            if gain>best:
                best,winner,word = gain,a,row
        if not best:
            raise RuntimeError(left)
        for j,(t,s) in zip(labels,pairs):
            u,v = j[word[t]],j[18+word[s]]
            if u != v:
                j[:] = [u if a==v else a for a in j]
        left -= best
        starts.append(winner)
        print(len(starts),best,left)
    tests = list(range(33))
    rng.shuffle(tests)
    screens = []
    words = [record(a) for a in starts]
    for t in tests:
        codes = list(range(18))
        rng.shuffle(codes)
        screens.append([codes[row[t]] for row in words])
    return dict(screens=screens, order=[tests.index(i) for i in range(33)], numerators=starts)

if __name__ == '__main__':
    Path(__file__).with_name('grid.json').write_text(json.dumps(search())+'\n')
