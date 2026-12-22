"""tracker #93 review probe: per-feature share of the synthetic GNB score's within-class variance (synthetic only).
Run: python3 -I probe_dilution_diag.py <worktree root>"""
import sys, math, random, statistics as S
sys.argv = sys.argv[:2]
exec(open(__file__.replace('_diag', '')).read().split("if __name__ == '__main__':")[0])
rng = random.Random(1)
rows = {d: [para(rng, sc.side_of_writer(meta[d][1]), 1.0) for _ in range(q_of[d])] for d in meta}
allr = [(f, 1 if sc.side_of_writer(meta[d][1]) == 'opponent' else 0) for d in meta for f, w in rows[d]]
keys = sorted({k for f, _ in allr for k in f})
tot = bc.gnb_scores(allr, [f for f, y in allr if y == 0], keys)
print('defender score sd', round(S.pstdev(tot), 2), 'median', round(S.median(tot), 2), 'min', round(min(tot), 1), 'max', round(max(tot), 1))
for k in keys:
    c = bc.gnb_scores(allr, [f for f, y in allr if y == 0], [k])
    print(f'{k:12s} contribution sd {S.pstdev(c):7.2f}')
