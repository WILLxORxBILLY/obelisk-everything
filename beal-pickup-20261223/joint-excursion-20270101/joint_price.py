"""Joint price of the actual excursion: per install word, with a substituted seed h + z:
  - does the install refuse (catch) some shift, and which;
  - for the shifts it does not refuse, is the hold chart exactly H + z (so the hold-point membership test and the source
    test are the same question about z)?
Information bound for source + history: 16 source worlds (z = 0 or 15 shifts) times (N + 1) histories."""
import json, collections, math
from excursion_census import b, H, BANKS, installs
G = [3, 35, 4, 68]; Z = [z for z in range(1, 256) if all(not b(z, g) for g in G)]
C = json.load(open("excursion_census.json")); out = {}
for bank, R in BANKS.items():
    for h in H:
        start = R + [h]; kinds = collections.Counter(); common = total = 0
        for path, Vt in installs(start):
            ref = set()
            for z in Z:
                V = list(start); V[8] ^= z; refused = False
                for (i, j) in path:
                    if not b(V[i], V[j]): refused = True; break
                    V[j] ^= V[i]
                if refused: ref.add(z); continue
                total += 1
                if sorted(x for x in V if (x ^ z) in H) == sorted(x ^ z for x in H) and sum(1 for x in V if x in H) == 0: common += 1
            kinds[len(ref)] += 1
        N = C[f"{bank}{h}"]["excursions (install, undo)"]
        out[f"{bank}{h}"] = {"installs by number of shifts refused": dict(sorted(kinds.items())),
                             "unrefused substituted installs whose hold chart is exactly H + z": f"{common} of {total}",
                             "information bound, source + history (bits)": round(math.log2(16 * (N + 1)), 2),
                             "price: reads + record bits": f"4 reads (1 supplied by the guard on a refusing install) + {C[f'{bank}{h}']['record to retrieve the excursion among all of them and the stopped world (bits)']} record bits"}
        print(bank, h, out[f"{bank}{h}"], flush=True)
json.dump(out, open("joint_price.json", "w"), indent=1)
