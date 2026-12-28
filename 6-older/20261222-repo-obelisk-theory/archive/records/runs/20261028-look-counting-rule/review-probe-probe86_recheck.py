# tracker #86 recheck probe (starscream): median conventions on the acceptance cases and on every #81 run;
# A-over-k scan edges, own code.
import sys, io, contextlib, statistics as st
src = open(sys.argv[2]).read(); g = {'__name__': 'lib'}; sys.argv = [sys.argv[0], sys.argv[1]]
with contextlib.redirect_stdout(io.StringIO()): exec(src, g)
build, G, w1, w2 = (g[x] for x in 'build G w1 w2'.split())
MED = {'mid': st.median, 'low': st.median_low, 'high': st.median_high}
def a(gp, k, c): return gp[1:] if len(gp) >= 2 and gp[0] >= k * MED[c](gp[1:]) else gp
def f(gp, k, c):
    if len(gp) < 2: return gp
    t = k * MED[c](gp); segs = [[]]
    for x in gp:
        if x >= t: segs.append([])
        else: segs[-1].append(x)
    return segs[max(range(len(segs)), key=lambda i: (len(segs[i]), -i))]
ACC = {'A1': [7]*5, 'A2': [82,1,3,3,1], 'A3': [15,16,4,1,3], 'A7': [246,3,9,9,3], 'A8': [2]*5, 'A9': [45,48,12,3,9], 'X7': [15,16,4,1,3,3]}
for c in MED:
    print(c, ' '.join(f"{nm}:{'/'.join(str(len(fn(gp,k,c))+1) for gp in ACC.values())}" for nm, fn, k in
                      [('a5', a, 5), ('a10', a, 10), ('a14', a, 14), ('f5', f, 5), ('f10', f, 10)]), ' order', list(ACC))
# every #81 run, all readings: does a10 / f5 / f10 differ across conventions?
rd = [('unit', w1, {}), ('unit', w2, {}), ('unit', w1, {'drop_disp': True}), ('unit', w1, {'shown_only': True}),
      ('section', w1, {}), ('section', w2, {}), ('section', w1, {'drop_disp': True}), ('section', w1, {'shown_only': True})]
for nm, fn, k in [('a10', a, 10), ('a5', a, 5), ('f5', f, 5), ('f10', f, 10)]:
    diffs = []
    for lvl, wf, kw in rd:
        for key, (ds, es) in build(lvl, wf, **kw).items():
            if len(ds) < 4: continue
            gp = G(ds); r = {c: len(fn(gp, k, c)) + 1 for c in MED}
            if len(set(r.values())) > 1: diffs.append((lvl, key[0][:20], key[1], gp, r))
    print(nm, 'runs differing across conventions:', len(diffs)); [print('   ', d) for d in diffs]
