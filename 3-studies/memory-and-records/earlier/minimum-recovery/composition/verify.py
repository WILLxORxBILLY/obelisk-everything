"""Finite search independent of the proofs. No probabilities or dynamics."""
from collections import Counter
from itertools import permutations, product

if not __debug__:
    raise RuntimeError("Enable assertions")
names = tuple(range(4))
perms = tuple(permutations(names))
pairs = tuple(product(names, repeat=2))
triples = tuple(product(names, repeat=3))


def unique(keys, vals):
    """Do the values depend only on the keys?"""
    seen = {}
    return all(seen.setdefault(k, v) == v for k, v in zip(keys, vals))


def sufficient(table, *, full=False):
    return unique(((table[x][y], table[y][z]) for x, y, z in triples),
                  (table[x][z] if full else x != z for x, y, z in triples))


def descends(table, f):
    return unique((table[x][y] for x, y in pairs),
                  (table[f[x]][f[y]] for x, y in pairs))


def anonymous(table):
    return all(descends(table, p) for p in perms)


def comparison(op):
    return tuple(tuple(op(x,y) for y in names) for x in names)


def main():
    answer = comparison(lambda x, y: x ^ y)
    coarse = comparison(lambda x, y: int(x != y))
    assert not sufficient(coarse)
    assert {(x != z) for x, y, z in triples if x != y and y != z} == {True, False}
    assert all((x ^ y) ^ (y ^ z) == (x ^ z) for x, y, z in triples)
    print("All 64 triples checked. Two inequality bits fail. Paired reports compose.")
    # Injection in both arguments is necessary. Normalize the first row
    # by a permutation of the output labels and enumerate every other row.
    square = []
    for rest in product(perms, repeat=3):
        table = (names,) + rest
        if all(len(set(col)) == 4 for col in zip(*table)):
            square.append(table)
    short = [t for t in square if sufficient(t)]
    strong = [t for t in short if sufficient(t, full=True)]
    invariant = [t for t in short if anonymous(t)]
    assert (len(square), len(short), len(strong)) == (24,10,4)
    assert invariant == [answer]
    print("With first row normalized:",len(square),"row/column injective,",
          len(short),"decide outer inequality,",len(strong),"recover outer report.")
    print("Exactly one sufficient table respects all 24 renamings. Its rows are",answer)
    alt = comparison(lambda x, y: (y - x) % 4)
    assert alt in strong and not anonymous(alt)
    assert alt[0][1] == alt[1][2] and alt[0][1] != alt[1][3]
    print("Oriented mod-four difference also composes. Swapping 2 and 3 breaks a tie.")
    modes = Counter()
    for f in product(names,repeat=4):
        linear = tuple(v ^ f[0] for v in f)
        assert descends(answer, f) == all(linear[x^y] == linear[x] ^ linear[y]
                                           for x,y in pairs)
        if descends(answer, f):
            modes[len(set(f))] += 1
    assert modes == {1:4,2:36,4:24}
    print("Of 256 contexts, 64 descend. Image size to count:",dict(modes))
    fixed = [f for f in product(names,repeat=4)
             if all(f[p[x]] == p[f[x]] for p in perms for x in names)]
    assert fixed == [names]
    print("Only identity commutes with every permutation as a function on single rules.")


if __name__ == "__main__":
    main()
