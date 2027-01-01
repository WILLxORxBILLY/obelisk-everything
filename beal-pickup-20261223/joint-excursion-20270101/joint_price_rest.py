"""E6 check: for unrefused substituted runs (install word, silent shift z) whose hold chart is not exactly H + z, what
the nine slots hold at the hold point: how many distinct axes shifted by z, how many extra copies, how many true
(unshifted) axes, how many axes under a different silent shift."""
import json, collections
from excursion_census import b, H, BANKS, installs
G = [3, 35, 4, 68]; Z = [z for z in range(1, 256) if all(not b(z, g) for g in G)]
W = {0}
for g in G: W |= {w ^ g for w in W}
out = {"Z meets W": sorted(set(Z) & W), "kinds": collections.Counter()}
for bank, R in BANKS.items():
    for h in H:
        start = R + [h]
        for path, _ in installs(start):
            for z in Z:
                V = list(start); V[8] ^= z; refused = False
                for (i, j) in path:
                    if not b(V[i], V[j]): refused = True; break
                    V[j] ^= V[i]
                if refused: continue
                sh = [x for x in V if (x ^ z) in H]; true = [x for x in V if x in H]
                other = [x for x in V if x not in sh and x not in true and any((x ^ a) in Z for a in H)]
                if sorted(sh) == sorted(a ^ z for a in H) and not true: k = "exactly H + z"
                else: k = f"{len(set(sh))} distinct shifted axes, {len(sh) - len(set(sh))} extra copies, {len(true)} true axes, {len(other)} under another shift"
                out["kinds"][k] += 1
out["kinds"] = dict(sorted(out["kinds"].items(), key=lambda kv: -kv[1]))
for k, v in out["kinds"].items(): print(v, k)
json.dump(out, open("joint_price_rest.json", "w"), indent=1)
