"""Most signed information a fixed supplied convention can carry about the excursion: for every position-wise
convention eps in {+-1}^10 (the same for all excursions of a seed), count distinct final sign vectors."""
import json, itertools
from excursion_census import H, BANKS, installs, undos
from excursion_signs import turn, start_signed
out = {}
for bank, R in BANKS.items():
    for h in H:
        start = R + [h]; G0 = start_signed(start)
        words = [list(p) + list(u) for p, V in installs(start) for u in undos(V, start)]
        best = (0, None)
        for eps in itertools.product((1, -1), repeat=10):
            seen = set()
            for w in words:
                G = G0
                for (i, j), e in zip(w, eps): G = turn(G, i, j, e)
                seen.add(tuple(G[t][0] != G0[t][0] for t in range(9)))
            if len(seen) > best[0]: best = (len(seen), eps)
        out[f"{bank}{h}"] = {"excursions": len(words), "most distinct final sign vectors under one fixed convention": best[0], "a convention attaining it": best[1]}
        print(bank, h, out[f"{bank}{h}"], flush=True)
json.dump(out, open("excursion_best_convention.json", "w"), indent=1)
