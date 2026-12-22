"""Check that three cells cannot force the five-symbol table.

Uppercase letters are opposites. The decoder sees just a flat tuple of
symbols. The independent count uses signed bags as in CountFromContrast.
"""
from itertools import product

BASE = "abst"
LETTERS = BASE + BASE.upper()
SYMBOL = {(0, 0): "0", (1, 0): "A", (-1, 0): "-A", (0, 1): "B", (0, -1): "-B"}


def entry(i, j):
    """ColumnWords.entry, naming a plan by its first response column."""
    if i.isupper() != j.isupper():
        i, j = j, i
    pair = i.lower() + j.lower()
    if pair in ("ab", "st"):
        return (1, 0)
    if pair in ("ba", "ts"):
        return (-1, 0)
    if pair in ("as", "ta", "sb", "tb"):
        return (0, 1)
    if pair in ("sa", "at", "bs", "bt"):
        return (0, -1)
    return (0, 0)


def alternate(i, j):
    if (i + j).lower() in ("st", "ts"):
        return entry(j, i)
    return entry(i, j)


def flat(label, p, w):
    return tuple(label(i, j) for i in p for j in w)


def decode(labels):
    return sum(a for a, _ in labels) == 0 and sum(b for _, b in labels) == 0


def bag(word):
    return tuple(word.count(i) - word.count(i.upper()) for i in BASE)


def count(p, w):
    a, b, s, t = bag(p)
    x, y, z, u = -b, a, -t, s
    h = (-z-u, u-z, x+y, x-y)
    v = bag(w)
    first = sum(i*j for i, j in zip((x, y, z, u), v))
    second = sum(i*j for i, j in zip(h, v))
    return 2*first**2 + second**2


def check(rows, cols):
    false_zero = missed_zero = 0
    for letters in product(LETTERS, repeat=rows + cols):
        p, w = letters[:rows], letters[rows:]
        zero = count(p, w) == 0
        assert decode(flat(entry, p, w)) == zero
        prediction = decode(flat(alternate, p, w))
        false_zero += prediction and not zero
        missed_zero += zero and not prediction
    total = len(LETTERS)**(rows + cols)
    print(f"{rows}x{cols}   {total:5d} pairs   {false_zero:3d} false zeros   "
          f"{missed_zero:3d} missed zeros")
    return false_zero, missed_zero


def main():
    for label in (entry, alternate):
        assert set(flat(label, LETTERS, LETTERS)) == set(SYMBOL)
    # Renaming preserves equality of entries.
    assert entry("a", "b") == entry("s", "t")
    assert alternate("a", "b") != alternate("s", "t")

    for cells in range(1, 5):
        for rows in range(1, cells + 1):
            if cells % rows:
                continue
            cols = cells // rows
            errors = check(rows, cols)
            assert errors == ((128, 0) if rows == cols == 2 else (0, 0))

    # A common decoder, even one ignoring arithmetic, cannot separate these.
    labels = flat(alternate, "as", "bt")
    assert labels == flat(alternate, "a", "btsB")
    assert decode(labels) and count("as", "bt") == 8 and count("a", "btsB") == 0
    print("Identical flat labels", [SYMBOL[x] for x in labels])
    print("count(as, bt) = 8    count(a, btsB) = 0")


if __name__ == "__main__":
    main()
