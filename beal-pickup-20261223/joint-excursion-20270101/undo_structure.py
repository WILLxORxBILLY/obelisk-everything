"""Structure of the grade-restoring undo words: is every undo a rearrangement of the install's own turns
(same multiset of (actor, target) pairs)?  Is it the exact reverse up to swapping adjacent turns that act on
disjoint slots (commuting turns)?"""
import json, collections
from excursion_census import BANKS, H, installs, undos
def commutes(t1, t2):
    (a, b), (c, d) = t1, t2
    return len({a, b} & {c, d}) == 0 or (b != c and d != a and b != d)   # neither writes a slot the other reads or writes
def reverse_class(w):
    """all words obtainable from w by swapping adjacent commuting turns"""
    seen = {tuple(w)}; stack = [tuple(w)]
    while stack:
        u = stack.pop()
        for k in range(len(u) - 1):
            if commutes(u[k], u[k + 1]):
                v = u[:k] + (u[k + 1], u[k]) + u[k + 2:]
                if v not in seen: seen.add(v); stack.append(v)
    return seen
out = {}
for bank, R in BANKS.items():
    for h in H:
        start = R + [h]; tot = same_multiset = in_class = 0
        for path, V in installs(start):
            cls = reverse_class(list(reversed(path)))
            for u in undos(V, start):
                tot += 1
                same_multiset += collections.Counter(u) == collections.Counter(path)
                in_class += tuple(u) in cls
        out[f"{bank}{h}"] = {"undos": tot, "same multiset of turns as the install": same_multiset, "exact reverse up to commuting swaps": in_class}
        print(bank, h, out[f"{bank}{h}"], flush=True)
json.dump(out, open("undo_structure.json", "w"), indent=1)
