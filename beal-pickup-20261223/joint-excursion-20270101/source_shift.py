"""The actual source through the excursion.  For each bank, true seed h and silent shift z (z in Z = W-perp, 15 nonzero),
run the same install words (all installs of the true seed) and their exact reverses with the substituted seed h + z:
  - is every write still a positive comparison?
  - at the hold point, are the installed axes exactly H + z (a common shift), and is every comparison between slots
    equal to the true run's (same image)?
  - after the undo, is the bank the start bank except slot 8 = h + z?
Also: which single comparisons with a trusted outside vector detect the shift (the r - 4 = 4 read law)."""
import json, itertools
from excursion_census import b, H, BANKS, installs
G = [3, 35, 4, 68]
Z = [z for z in range(1, 256) if all(not b(z, g) for g in G)]
assert len(Z) == 15
out = {}
for bank, R in BANKS.items():
    for h in H:
        start = R + [h]; ok_legal = ok_shift = ok_image = ok_return = True; n = 0
        for path, Vtrue in installs(start):
            word = list(path) + list(reversed(path))
            # true run, grade snapshots
            T = [list(start)]
            for (i, j) in word:
                V = list(T[-1]); V[j] ^= V[i]; T.append(V)
            for z in Z:
                n += 1; V = list(start); V[8] ^= z; Ssnap = [list(V)]
                for (i, j) in word:
                    if not b(V[i], V[j]): ok_legal = False
                    V[j] ^= V[i]; Ssnap.append(list(V))
                hold = Ssnap[5]
                if sorted(x for x in hold if (x ^ z) in H) != sorted(x ^ z for x in H): ok_shift = False
                for t in range(11):
                    if any(b(Ssnap[t][a], Ssnap[t][c]) != b(T[t][a], T[t][c]) for a in range(9) for c in range(9)): ok_image = False
                if Ssnap[10][:8] != start[:8] or Ssnap[10][8] != h ^ z: ok_return = False
        out[f"{bank}{h}"] = {"runs (install x shift)": n, "every write still positive": ok_legal, "hold chart is exactly H + z": ok_shift,
                             "every slot comparison equals the true run's, at every turn": ok_image, "returns the start bank except slot 8 = h + z": ok_return}
        print(bank, h, out[f"{bank}{h}"], flush=True)
# detection: trusted outside vectors t (with b(t, g) = 0 for the parents, i.e. t in Z) read against slot 8
reads = {t: [z for z in Z if b(t, z)] for t in range(1, 256) if all(not b(t, g) for g in G)}
three = all(any(all(not b(t, z) for t in ts) for z in Z) for ts in itertools.combinations(reads, 3))
four = any(all(any(b(t, z) for t in ts) for z in Z) for ts in itertools.combinations(reads, 4))
out["reads"] = {"trusted Z-vectors available": len(reads), "every 3 reads of slot 8 leave some shift unseen": three, "some 4 reads see every shift": four}
print(out["reads"]); json.dump(out, open("source_shift.json", "w"), indent=1)
