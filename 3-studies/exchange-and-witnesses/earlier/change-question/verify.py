"""Shortest single-word test with the SET of adjacent disagreement traces.

Run python3 verify.py with shorter.txt beside this file. Python 3.9+, stdlib.
Machines emit before updating, with no restriction on answers or transitions.
Each input letter is fixed by name when comparing two machines. Equivalence
allows renaming states and one global complement of all answer bits.

The file shorter.txt contains one machine per word of length ≤8 up to letter
renaming that uses all three letters. Each line gives the word, three answer
tables, then three transition tables. Both groups are in X,Z,Y order.
The checker verifies these certificates independently of their generator.
"""
from itertools import permutations, product
from pathlib import Path

ALPHABET = 'XZY'
TEST = 'XZYZYXYXZ'
S = range(4)
PERMS = list(permutations(S))
A = ((0,0,1,1), (0,1,0,1), (0,1,1,0))
T = tuple(tuple(i ^ q for i in S) for q in (1,2,3))


def traces(word, a=A, t=T):
    """One full absolute trace per initial state."""
    out = []
    for s in S:
        bits = []
        for c in word:
            q = ALPHABET.index(c)
            bits.append(a[q][s])
            s = t[q][s]
        out.append(tuple(bits))
    return tuple(out)


def differences(rows):
    return tuple(tuple(x ^ y for x,y in zip(row, row[1:])) for row in rows)


def orbit():
    """p maps new state labels to old labels."""
    for p, b in product(PERMS, (0,1)):
        a = tuple(tuple(row[i] ^ b for i in p) for row in A)
        t = tuple(tuple(p.index(row[i]) for i in p) for row in T)
        yield (a,t)


def shorter():
    # If a word omits a letter, replace that transition by the identity.
    # Permuting the letters permutes the three nonzero profiles, so the
    # target is unchanged up to relabeling. Normalize by first appearance.
    words = {''.join(w) for n in range(3,9) for w in product(ALPHABET, repeat=n)
             if ''.join(dict.fromkeys(w)) == ALPHABET}
    originals = set(orbit())
    count = len(words)
    with Path(__file__).with_name('shorter.txt').open() as f:
        for line in f:
            word, *fields = line.split()
            words.remove(word)
            tables = tuple(tuple(map(int,col)) for col in fields)
            assert len(tables) == 6 and all(len(col) == 4 for col in tables)
            a,t = tables[:3],tables[3:]
            assert all(b in (0,1) for col in a for b in col)
            assert all(j in S for col in t for j in col)
            assert (a,t) not in originals
            assert set(differences(traces(word,a,t))) == set(differences(traces(word)))
    assert not words
    print('Verified inequivalent shorter witnesses for',count,'words using all letters of length up to eight.')


def optimal():
    # The four observed traces force four distinct starts, labeled by the
    # target trace they produce. Each absolute row is fixed up to one flip.
    # A global complement lets us set the first row's flip to zero.
    rows = traces(TEST)
    ds = differences(rows)
    assert len(set(ds)) == 4
    print(TEST, 'adjacent XORs:', *(''.join(map(str,row)) for row in ds))
    # The last three questions also yield four distinct adjacent XOR pairs.
    # No two starts have merged when these begin. Since every letter occurs
    # before them, each transition acts on all four states as a permutation.
    assert len({row[-2:] for row in ds}) == 4
    assert set(TEST[:-3]) == set(ALPHABET)
    assert TEST[:3] == ALPHABET
    qs = tuple(map(ALPHABET.index,TEST))
    solved = []
    scanned = 0
    for extra in product((0,1), repeat=3):
        flips = (0,) + extra
        columns = [tuple(row[j]^b for row,b in zip(rows,flips)) for j in range(len(TEST))]
        for t in product(PERMS, repeat=3):
            scanned += 1
            # The first three letters expose one full answer table apiece.
            # Derive the tables from the required columns and verify all
            # remaining columns for the same four starts.
            p = tuple(S)
            a = []
            for j,q in enumerate(qs):
                if j < 3:
                    a.append(tuple(columns[j][p.index(i)] for i in S))
                elif tuple(a[q][i] for i in p) != columns[j]:
                    break
                p = tuple(t[q][i] for i in p)
            else:
                solved.append((tuple(a),t))
    assert solved == [(A,T)]
    print(scanned,'normalized choices checked, unique solution', solved[0])


if __name__ == '__main__':
    if not __debug__:
        raise SystemExit('Run without -O so the assertions are enabled.')
    shorter()
    optimal()
