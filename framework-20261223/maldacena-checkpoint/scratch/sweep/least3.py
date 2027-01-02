import itertools, sys
sys.argv = [sys.argv[0], "10"]
exec(open("least2.py").read().split("worlds = [")[0])
worlds = [("one pair", 1, [1, 2]), ("two pairs alone", 2, [1, 2, 4, 8]), ("two pairs and one link", 2, [1, 2, 4, 8, 5]),
          ("three pairs and two links", 3, [1, 2, 4, 8, 16, 32, 5, 20]), ("two pairs, all three links", 2, [1, 2, 4, 8, 5, 10, 15])]
for name, m, start in worlds:
    st = dp(m, start, 10); rec = {}
    for (mean, sg, d), P in st.items():
        r = rec.setdefault((mean, sg), {"e": d, "par": set(), "L": 10**9})
        r["e"] = min(r["e"], d); r["par"] |= set(P); r["L"] = min(r["L"], min(P.values()))
    # fewest start things summing to the meaning, among those whose count has the record's parity (leaves = acts + 1)
    sums = {}
    for k in range(1, 12):
        for combo in itertools.combinations_with_replacement(range(len(start)), k):
            v = 0
            for c in combo: v ^= start[c]
            sums.setdefault((v, k & 1), k)
    byE = {}; ok = 0; maxL = 0
    for (mean, sg), r in rec.items():
        par = next(iter(r["par"])); leaves = sums.get((mean, (par + 1) & 1))
        ok += (r["L"] + 1 == leaves); maxL = max(maxL, r["L"])
        byE.setdefault(r["e"], set()).add(r["L"])
    print(f"{name}: {len(rec)} records; least acts + 1 = fewest start things summing to the meaning with the record's parity: {ok} of {len(rec)};"
          f" least acts by round end: {dict(sorted((e, sorted(v)) for e, v in byE.items()))}; largest least {maxL}")
