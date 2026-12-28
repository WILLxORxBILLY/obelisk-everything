"""Check the supplied five-wire strategy and every four-wire auxiliary product."""
from itertools import combinations, product

base = ('01+', '1+0', '+01', '---')
matchings = ((0,1,2,3), (0,2,1,3), (0,3,1,2))


def beta(a, b):
    return ((a >> 5) & b).bit_count() % 2


def B(a,b):
    return beta(a,b) ^ beta(b,a)


def state(word):
    out = {0:0}
    for j, sign in enumerate(word):
        v = (1 if sign in '+-' else 32) << j
        out.update({k ^ v: r ^ int(sign in '1-') for k,r in out.items()})
    return out


def ask(s,c,r):
    if c in s and s[c] != r:
        return None
    t = {v:a for v,a in s.items() if not B(c,v)}
    t.update({v^c:a^r^beta(v,c) for v,a in t.items()})
    return t


def conflicts(a,b):
    return {v for v in a.keys() & b.keys() if a[v] != b[v]}


def obstructed(rows):
    return all(B(v,w) for i,j,k,l in matchings
               for v in conflicts(rows[i],rows[j]) for w in conflicts(rows[k],rows[l]))


def four():
    choices = [(z<<5)+x for z in range(16) for x in range(16)
               if (z or x) and (z & x).bit_count()%2 == 0]
    assert len(choices) == 135
    cases = 0
    for extra in product('01+-', repeat=4):
        rows = [state(a+b) for a,b in zip(base, extra)]
        if not obstructed(rows):
            continue
        cases += 1
        for c in choices:
            # Some branch keeps an inseparable pair or all four with
            # opposing witnesses still conflicting, on <=3 remaining wires.
            for r in (0,1):
                alive = [t for s in rows if (t := ask(s,c,r)) is not None]
                if any(not conflicts(i,j) for i,j in combinations(alive,2)):
                    break
                if len(alive)==4 and obstructed(alive):
                    break
            else:
                raise AssertionError((extra,c))
    print('four wires:',cases,'obstructed extensions x',len(choices),'possible first questions')


def five():
    rows = [state(a+b) for a,b in zip(base, ('+0','0+','00','00'))]
    assert obstructed(rows)
    a,b = 8,16
    for r in (0,1):
        post = [ask(s,a^b,r) for s in rows]
        # X_a differs by r between 0,1. If r=0 use Z_1 X_a.
        u = a if r else a ^ 32
        v = 1 if r else 1 ^ (a<<5) ^ (b<<5)
        assert u in conflicts(*post[:2]) and v in conflicts(*post[2:]) and not B(u,v)
        for answer in (0,1):
            alive = [t for s in post if (t := ask(s,u,answer)) is not None]
            assert len(alive) <= 3 and all(conflicts(i,j) for i,j in combinations(alive,2))
        print('five wires: reply',r,'commuting charge IDs',u,v,'both continuations pass')


if __name__ == '__main__':
    four()
    five()
