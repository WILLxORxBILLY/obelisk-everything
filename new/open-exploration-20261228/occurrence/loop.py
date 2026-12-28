"""Exhaust all replies, including arbitrarily many repetitions via closure."""
from itertools import combinations
from Action import common, follow, moves, conflicts, menu, B
from Selection import seven

report = dict(zip("ABCDEFG", "ABCDEFC"))

def solvable(bank):
    if len({report[i] for i in bank}) <= 1:
        return True
    if any(report[i] != report[j] and not conflicts(bank[i], bank[j])
           for i,j in combinations(bank,2)):
        return False
    return any(all(solvable(follow(bank,q,r)) for r in (0,1)) for q in moves(bank))

def freeze(bank):
    return tuple((i,tuple(sorted(s.items()))) for i,s in sorted(bank.items()))

def check():
    start = seven()
    assert common(start) == {0} and B(24,256) and {24,256} <= set(menu)
    todo = [(start,24)]
    seen = {}
    while todo:
        bank,q = todo.pop()
        k = freeze(bank)
        if k in seen:
            assert seen[k] == q
            continue
        seen[k] = q
        assert bank.keys() == start.keys()
        assert common(bank) == ({0} if bank == start else {0,24^256^q})
        assert all(q not in s for s in bank.values())
        assert solvable(bank)
        exits = [c for c in moves(bank) if all(solvable(follow(bank,c,r)) for r in (0,1))]
        assert exits
        print("node",len(seen)-1,"ask",q,"safe rank increases",exits)
        for r in (0,1):
            child = follow(bank,q,r)
            assert child.keys() == start.keys()
            assert all(set(s) != set(child[i]) for i,s in bank.items())
            todo.append((child,24^256^q))
    assert len(seen)==9
    print("closed after initial step: 8 banks, 16 transitions plus 2 from start")

if __name__ == "__main__":
    check()
