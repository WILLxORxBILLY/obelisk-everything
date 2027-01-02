# tracker #87 review probe (adversarial): would gate C1 pass a wrong calendar? arm87 on #82's stands with Madison's
# gaps reversed (1:3:3:1:82) and slightly perturbed (82:1:3:3:1.01), compared with stands82.json's M6 rows.
import sys, json, os
sys.dont_write_bytecode = True
ROOTM, REAL = sys.argv[1], sys.argv[2]
sys.path.insert(0, os.path.join(ROOTM, 'records', 'runs', '20261028-counted-calendars'))
import counted87 as C
U = C.U
C.T._init(os.path.join(REAL, 'records/runs/20261027-ident-test-v5/work/sector_cache.json'))
ref = json.load(open(os.path.join(REAL, 'records/runs/20261027-uneven-spacing/stands82.json')))
k = next(iter(ref)); print('stands82 top-level keys sample:', list(ref)[:3], type(ref[k]).__name__)
def rs(g): n = float(len(g)); t = float(sum(g)); return tuple(n * x / t for x in g)
for lab, g in (('true M', (82, 1, 3, 3, 1)), ('reversed', (1, 3, 3, 1, 82)), ('perturbed', (82, 1, 3, 3, 1.01))):
    r = rs(g); ta = U.taus_of(r)
    same = tot = 0
    for i in (500010, 500030):
        ds, tgt = U.shared_targets('su82', i)
        out, info, _, _ = C.arm87('su82', i, r, ta, ds, tgt)
        row = ref[str(i)]['M6'] if 'M6' in ref[str(i)] else None
        for w in C.WORLDS:
            tot += 1
            same += row is not None and [out[w]['pass'], out[w]['db'], out[w]['dc']] == list(row[w][:3])
        C.lik._MEMO.clear()
    print(f"  {lab} {g}: {same} of {tot} (stand, world) rows equal #82's M6 -> C1 {'PASS' if same == tot else 'FAIL'}")
