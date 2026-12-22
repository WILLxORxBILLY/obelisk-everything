# tracker #86 review probe (starscream): per-run counts and longest-window shares, independent build.
import sys, io, contextlib
src = open(sys.argv[2]).read()
g = {'__name__': 'lib'}; sys.argv = [sys.argv[0], sys.argv[1]]
with contextlib.redirect_stdout(io.StringIO()): exec(src, g)
build, G, r_a, r_e, r_f, r_b, r_g, n_clusters, w1, w2 = (g[x] for x in 'build G r_a r_e r_f r_b r_g n_clusters w1 w2'.split())
def sh(gg): return round(max(gg)/sum(gg), 2) if gg and sum(gg) else None
readings = [('clause W1', 'unit', w1, {}), ('clause W2', 'unit', w2, {}), ('clause disp', 'unit', w1, {'drop_disp': True}),
            ('clause shown', 'unit', w1, {'shown_only': True}), ('section W1', 'section', w1, {}), ('section W2', 'section', w2, {}),
            ('section disp', 'section', w1, {'drop_disp': True}), ('section shown', 'section', w1, {'shown_only': True})]
for nm, lvl, wf, kw in readings:
    S = build(lvl, wf, **kw)
    big = {k: v for k, v in S.items() if len(v[0]) >= 4}
    n6 = sum(1 for v in big.values() if len(v[0]) >= 6)
    print(f'== {nm}: stands>=4 {len(big)}  >=6 {n6}')
    for k, (ds, es) in sorted(big.items(), key=lambda kv: -len(kv[1][0])):
        g0 = G(ds)
        row = []
        for lab, fn in (('a3', lambda x: r_a(x, 3)), ('a5', lambda x: r_a(x, 5)), ('a6', lambda x: r_a(x, 6)), ('a10', lambda x: r_a(x, 10)),
                        ('e3', lambda x: r_e(x, 3)), ('f5', lambda x: r_f(x, 5)), ('b28', lambda x: r_b(x, 28)), ('b60', lambda x: r_b(x, 60)),
                        ('g75', lambda x: r_g(x, .75))):
            kept = fn(g0); row.append(f'{lab}={len(kept)+1}/{sh(kept)}')
        print(f'  {k[0][:26]:26s} {k[1]:24s} {":".join(map(str,g0)):40s} I={len(ds)}/{sh(g0)} ' + ' '.join(row))
