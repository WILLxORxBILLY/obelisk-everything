proof = """
 0  1 1212210010202001210011220210020110200210211200212001020100211113
 1  6 2211110110202001111022110210010220100120112201111002020110111122
 3  9 2211210010201002210012120120020110200120121210111002020110111122
 9  6 2121210011101002120012120120110110110120212101112001020100121122
11 18 2211111020101002111022110210010210110210113110112001010200121221
15  9 1221210010112001210013110120010210110120212101112001010201111122
25  2 3111110111101011111013110111110110111110113101111101011110111113
27  6 3111111011101002111013110111110110111110113101111101010210111122
31  6 3111120010111011111021120210020110110210113110111101011110111113
63  1 2121210010111101110113110120110120100111122100211101011110111113
"""
from itertools import combinations, permutations, product
T = list(product(range(4), repeat=3))
K = list(permutations((1, 2, 3), 2))
def check(bag, d, m):
    assert sum(bag.values()) == 4*d + 12*m
    assert all(bag[t] >= int(len(set(t)) < 3) for t in T)
    for i,j in combinations(range(3), 2):
        for a,b in product(range(4), repeat=2):
            z = sum(bag[t] for t in T if (t[i],t[j]) == (a,b))
            assert z == (d if a == b else m)
    joins = {(a^b,b^c) for (a,b,c),n in bag.items() if n}
    return sum(1 << k for k,w in enumerate(K) if w in joins)
seen = set()
for line in proof.strip().splitlines():
    mask, count, digits = line.split()
    assert len(digits) == 64
    bag = dict(zip(T,map(int,digits)))
    assert check(bag,6,3) == int(mask)
    orbit = set()
    for q in permutations(range(3)):
        for r in permutations((1,2,3)):
            p = (0,) + r
            b = {tuple(p[t[i]] for i in q): n for t,n in bag.items()}
            orbit.add(check(b,6,3))
    assert len(orbit) == int(count)
    seen.update(orbit)
assert seen == set(range(64))
print("PASS: ten (6,3) orbit representatives cover all 64 masks.")
