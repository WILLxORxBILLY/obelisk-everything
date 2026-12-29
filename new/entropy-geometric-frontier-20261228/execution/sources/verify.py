"""Exact integer tests for the return-to-root continuation tree, no random input."""
from collections import Counter
from fractions import Fraction
from pathlib import Path
import sys

if not __debug__: raise RuntimeError("Assertions required")
print('Python', sys.version.split()[0])

# State = (record, binary rank). Every edge tuple is an F18 actor.
def move(x, a):
    i, r = x
    f, v, t = a
    if i == f: return v, r ^ t
    if i == v: return f, r ^ t
    return x

# The two different orders below even read different amounts of history.
def actual(x, n, menu, permute):
    counts = Counter()
    def walk(y, k):
        if k == 0: return
        acts = menu(y[0])
        if permute:
            off = (counts[y] + k) % len(acts)
            acts = (acts[off:] + acts[:off])[::-1]
        for a in acts:
            counts[y] += 1
            z = move(y, a)
            walk(z, k - 1)
            counts[z] += 1
            assert move(z, a) == y
    walk(x, n)
    return counts

def predicted(x, n, menu):
    level = Counter([x])
    counts = Counter()
    for _ in range(n):
        child = Counter()
        for y, c in level.items():
            for a in menu(y[0]):
                child[move(y, a)] += c
        for y, c in level.items(): counts[y] += len(menu(y[0])) * c
        counts.update(child)
        level = child
    return counts

# 2 flats, 2 profiles, 2 rank values. The loop changes rank.
small = [(0,2,0),(1,2,0),(1,3,0),(0,3,1)]
def uneven(i):
    return small + [small[(2,0,0,2)[i]]]
for menu in [lambda i: small, uneven]:
    d = len(menu(0))
    for i in range(4):
        for u in range(2):
            for n in range(1,7):
                c = predicted((i,u), n, menu)
                assert c.total() == 2 * sum(d**k for k in range(1,n+1))
                assert c == actual((i,u), n, menu, True) == actual((i,u), n, menu, False)
    print('Arity', d, 'depths 1 to 6, all 8 roots and both orders agree')
for n in range(1,17):
    assert actual((0,0),n,lambda i:[(0,1,0)],True) == {(0,0):n,(1,0):n}
print('Period-two endpoint failure, equal counts on the two traversals verified')

# Verify the actual 4,000 actors, common arities, connectedness and invariant masses.
path = Path(__file__).resolve().parents[2]/'sweep'/'optimal'/'commands.txt'
actors = sorted({tuple(map(int,s.split())) for s in path.read_text().splitlines()})
assert len(actors)==4000
assert all(0<=i<286<=j<294 and 0<=h<512 for i,j,h in actors)
items=range(294)
by_record = [[a for a in actors if i in a[:2]] for i in items]
idle = [next(a for a in actors if i not in a[:2]) for i in items]
assert by_record[66] == [(66,287,12),(66,290,11)]
print('Incident actors at 66',by_record[66])
seen = {(0,0)}
pending = list(seen)
while pending:
    x = pending.pop()
    for a in by_record[x[0]]:
        y = move(x,a)
        if y not in seen:
            seen.add(y)
            pending.append(y)
assert len(seen)==294*512
print('Connected component',len(seen),'states')
def test(name,d,extras,w):
    # Every real move is an XOR bijection on complete fibres. For the idle
    # coordinates the two directed counts are always identical.
    n = []
    for i in items:
        extra = extras(i)
        assert set(extra)<=actor_set and len(actors)+len(extra)==d
        n.append(Counter(extra))
    for a in actors:
        i,j,t = a
        assert w(i)*(1+n[i][a]) == w(j)*(1+n[j][a])
    total = sum(w(i) for i in items)
    assert all(w(j)==1 for j in range(286,294))
    print(name,'arity',d,'flat/word',sorted(set(512*w(i) for i in range(286))),
          'theta',Fraction(8,total),'gain on 66 versus 287',Fraction(w(66)-1,total))
actor_set = set(actors)
def bonus(i):
    return [next((a for a in by_record[66] if a[1]==i), idle[i])]
test('Once',4000,lambda i:[],lambda i:1)
test('Idle repeat',4001,lambda i:[idle[i]],lambda i:1)
test('Two adjusted rows',4001,bonus,lambda i:1+(i==66))
test('All doubled',8000,lambda i:actors,lambda i:1)
test('Every flat biased',8000,lambda i:actors if i>=286 else
     [a if i not in a[:2] else idle[i] for a in actors],lambda i:1+(i<286))
print('PASS')
