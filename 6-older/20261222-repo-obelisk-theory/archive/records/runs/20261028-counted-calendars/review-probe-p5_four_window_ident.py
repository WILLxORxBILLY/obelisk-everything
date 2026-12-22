# tracker #87 review probe: the new four-window reading (E5 = arm87 at even gaps, four windows) against six78's own
# code path at n = 4 (six78.build_worlds, pilot64.score_job at five windows, six78.merged(rec, 4)), which gate C1 does
# not check (C1 checks n = 3 and n = 5 only). Non-route worlds, plus route worlds held within looks 0-4.
import sys, json, os
sys.dont_write_bytecode = True
ROOTM, REAL, n, step, off = sys.argv[1], sys.argv[2], int(sys.argv[3]), int(sys.argv[4]), int(sys.argv[5])
sys.path.insert(0, os.path.join(ROOTM, 'records', 'runs', '20261028-counted-calendars'))
import counted87 as C
S6, P = C.S6, C.P
C.T._init(os.path.join(REAL, 'records/runs/20261027-ident-test-v5/work/sector_cache.json'))
st = json.load(open(os.path.join(REAL, 'records/runs/20261028-counted-calendars/stands87.json')))
k0 = list(st)[0]; print('stands87 row format e.g.', st[k0]['E5']['mover|tent'])
bad = cells = 0
for j in range(n):
    i = 600000 + off + step * j
    g, worlds, info = S6.build_worlds('cc87', i)
    to_score = {w: v for w, v in worlds.items() if not (w.startswith('route|') and info['held_at'][w[6:]] is None)}
    sc6 = P.score_job(('six', 'cc87', 'D', i, S6.SIGMA, 'gauss', to_score, 5))[5]
    for w in C.WORLDS:
        if w.startswith('route|'):
            k = info['held_at'][w[6:]]
            if k is None or k > 4:
                continue
        s = S6.merged(sc6[w], 4)
        ref = st[str(i)]['E5'][w]
        cells += 1
        if [s['pass'], s['db'], s['dc']] != list(ref[:3]):
            bad += 1
            if bad < 8: print('DIFF', i, w, [s['pass'], s['db'], s['dc']], ref)
    C.lik._MEMO.clear()
print(f"tracker #87 review p5: E5 (arm87, four windows) vs six78.merged(., 4) on {n} run stands: {cells} cells, {bad} differ")
