"""Exact shared parity closures on globally silent opposite six-site inputs."""
from itertools import combinations, product
from pathlib import Path
from runpy import run_path
from functools import reduce
from operator import xor

r=run_path(str(Path(__file__).with_name("rank.py")))
c=r["c"]
cases=[
 ("L",368,[2,2,2,2,1,1,1,1,2,2]),
 ("L",360,[1,1,2,2,3,3,3,3,3,3]),
 ("L",320,[3,5,9,20,12,17,24,18,6,10]),
 ("L",312,[3,5,9,17,10,18,6,12,24,20]),
 ("L",240,[4,2,16,9,10,12,3,8,6,20]),
 ("R",240,[4,8,16,6,5,3,12,20,18,9]),
 ("L",232,[6,20,16,2,10,4,8,9,3,12]),
 ("R",232,[9,3,16,12,5,18,4,8,6,20]),
 ("L",225,c["RIGHT"]),
]
hit,edges=c["hit"],set(c["ALL"])
contacts={(i,j) for i,j in product(edges,repeat=2) if hit(i,j)}


def all_sums(xs):
    out=[0]
    for x in xs:
        out += [v^x for v in out]
    return out


def test(side,expected,other):
    actual = c["LEFT" if side=="L" else "RIGHT"]
    assert len(other)==10 and set(other)<=edges
    assert {reduce(xor,t) for t in (actual,other)}=={0,31}
    for t in (actual,other):
        seen={t[0]}
        for _ in range(10):
            seen.update(y for y in t if any(hit(x,y) for x in seen))
        assert seen==set(t)
    l,m = all_sums(actual),all_sums(other)
    parity=[1<<i for i in range(10)]
    made=set(parity)
    for i,a in enumerate(parity):
        for b in parity[:i]:
            if (a^b) not in made and hit(l[a],l[b]) and hit(m[a],m[b]):
                parity.append(a^b)
                made.add(a^b)
    assert len(made)==expected
    assert made=={i for i in range(1024) if l[i] in edges and m[i] in edges}
    bank={(l[i],m[i]) for i in parity}
    pairs={(x,y) for x,y in product(bank,repeat=2) if hit(x[0],y[0]) and hit(x[1],y[1])}
    count = tuple(len({p[j] for p in bank}) for j in (0,1))
    use=tuple(len({(x[j],y[j]) for x,y in pairs}) for j in (0,1))
    minima = tuple(min(sum(hit(x[j],y[j]) and not hit(x[1-j],y[1-j]) for y in bank)
                       for x in bank) for j in (0,1))
    assert len(set(other))==10 or expected in (368,360)
    if expected in (232,225):
        assert use==(120,120)
    if expected==360:
        assert use[0]==120
    if expected==312:
        assert count==(15,10) and use==(120,60)
    basis={}
    for a,b in combinations(parity,2):
        if hit(l[a],l[b]) and hit(m[a],m[b]):
            v=r["row"](a,b)
            while v and v.bit_length() in basis:
                v^=basis[v.bit_length()]
            if v:
                basis[v.bit_length()]=v
    assert len(basis)<=44
    if expected in (232,225,312):
        assert len(basis)==44
    print(side,expected,len(set(other)),count,use,len(bank),len(pairs),len(basis),minima)


if __name__=="__main__":
    print("input, common parities, distinct alternate roles, projected meanings, projected contacts,",
          "joint meanings, joint contacts, equation rank, minimum one-sided partner values")
    for case in cases:
        test(*case)
    print("PASS")
