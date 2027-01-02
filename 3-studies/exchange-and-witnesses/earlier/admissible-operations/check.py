"""Enumerate response maps from the two comparison tests, then compare to the formula."""
from itertools import product

def check(n):
    V = range(2**n)
    D = V[1:]
    mask = sum(1 << i for i in range(0, n, 2))
    def B(x, y):
        return bin(((x >> 1 & y) ^ (y >> 1 & x)) & mask).count("1") % 2
    neighbors = {x: {y for y in V if B(x,y)} for x in V}
    def search(domains, assigned):
        if not domains:
            yield tuple(assigned[x] for x in D)
            return
        x = min(domains, key=lambda z: len(domains[z]))
        for u in domains[x]:
            rest = {y: (choices & neighbors[u] if y in neighbors[x] else choices)
                    for y, choices in domains.items() if y != x}
            if all(rest.values()):
                yield from search(rest, {**assigned, x:u})
    identity = tuple(D)
    turns = []
    menus = 1
    for q in V:
        domains = {x:{u for u in V if neighbors[u] <= neighbors[x] | neighbors[q]} for x in D}
        answers = set(search(domains, {}))
        turn = tuple(x ^ (q if B(x,q) else 0) for x in D)
        assert answers == {identity, turn}
        menus *= len(answers)
        if q:
            turns.append(turn)
    assert menus == 2**len(D)
    group = {identity}
    todo = [identity]
    while todo:
        p = todo.pop()
        for t in turns:
            r = tuple(t[x-1] for x in p)
            if r not in group:
                group.add(r)
                todo.append(r)
    assert len(group) == {2:6, 4:720}[n]
    invariant = sum(all(all(bits[x-1] == bits[t[x-1]-1] for x in D) for t in turns)
                    for bits in product([0,1], repeat=len(D)))
    assert invariant == 2
    print(f'{n} bits, {len(D)} active controls, {menus} menus, {invariant} invariant, {len(group)} generated permutations')

for dimension in (2,4):
    check(dimension)
