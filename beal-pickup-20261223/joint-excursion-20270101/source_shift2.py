"""Classify each (install word, silent shift z) run of the excursion with a substituted seed h + z:
  unseen   - every write positive and every slot comparison equal to the true run's at every turn;
  refused  - some write is no longer a positive comparison (the host refuses it: a read, for free);
  visible  - all writes positive, but some slot comparison differs from the true run's.
Then: the least number of excursions (install words, run in full) whose refusals together catch all 15 shifts."""
import json, itertools, collections
from excursion_census import b, H, BANKS, installs
G = [3, 35, 4, 68]; Z = [z for z in range(1, 256) if all(not b(z, g) for g in G)]
out = {}
for bank, R in BANKS.items():
    for h in H:
        start = R + [h]; cls = collections.Counter(); catches = []
        for path, _ in installs(start):
            word = list(path) + list(reversed(path)); T = [list(start)]
            for (i, j) in word:
                V = list(T[-1]); V[j] ^= V[i]; T.append(V)
            caught = set()
            for z in Z:
                V = list(start); V[8] ^= z; refused = False; visible = False
                for t, (i, j) in enumerate(word):
                    if not b(V[i], V[j]): refused = True; break
                    V[j] ^= V[i]
                    if any(b(V[a], V[c]) != b(T[t + 1][a], T[t + 1][c]) for a in range(9) for c in range(9)): visible = True
                k = "refused" if refused else "visible" if visible else "unseen"; cls[k] += 1
                if refused: caught.add(z)
            catches.append(frozenset(caught))
        # least number of excursions whose refusals cover all shifts
        allz = frozenset(Z); best = None
        for k in range(1, 6):
            if any(frozenset().union(*c) == allz for c in itertools.combinations(set(catches), k)): best = k; break
        laundering = sum(1 for c in catches if not c)
        out[f"{bank}{h}"] = {"runs": sum(cls.values()), "classes": dict(cls), "installs whose refusals catch no shift (launder every substitute)": laundering,
                             "installs": len(catches), "least excursions whose refusals catch all 15 shifts": best}
        print(bank, h, out[f"{bank}{h}"], flush=True)
json.dump(out, open("source_shift2.json", "w"), indent=1)
