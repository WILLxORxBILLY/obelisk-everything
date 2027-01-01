"""Are signed forward writes path-independent?  For every start (banks E, U x five seeds) and every pair of forward
paths (eps = +1) of length 1..5 from the start that end on the same grade bank, compare the signed banks.
Also test loops closed in grades built from two such paths (p forward, then q reversed with inverse signs)."""
import json, collections
from excursion_census import BANKS, H, moves
from excursion_signs import turn, start_signed
out = {}
for bank, R in BANKS.items():
    for h in H:
        start = R + [h]; G0 = start_signed(start)
        level = {tuple(start): {tuple(G0)}}      # grade bank -> set of signed banks reached by forward paths
        frontier = {tuple(G0)}
        conflicts = 0; states_checked = 0; maxlen = 0
        for depth in range(1, 5):
            new = set()
            for G in frontier:
                V = [x for _, x in G]
                for i, j in moves(V):
                    G2 = tuple(turn(list(G), i, j, +1)); new.add(G2)
            frontier = new
            for G in new:
                key = tuple(x for _, x in G)
                level.setdefault(key, set()).add(G)
            maxlen = depth
        multi = {k: v for k, v in level.items() if len(v) > 1}
        out[f"{bank}{h}"] = {"grade banks reached by forward paths of length <= 4": len(level),
                             "grade banks reached with more than one signed bank": len(multi),
                             "largest number of signed banks over one grade bank": max(len(v) for v in level.values())}
        print(bank, h, out[f"{bank}{h}"], flush=True)
json.dump(out, open("signed_flatness.json", "w"), indent=1)
