# tracker #87 review probe: T66 (and others) sector honest-mover Delta_b / Delta_c, calibration (ca87) vs run (cc87)
import json, sys, math
R = sys.argv[1]
cal = json.load(open(R + '/calib87.json'))
st = json.load(open(R + '/stands87.json'))
taus = cal  # thresholds
for c in ('E4', 'T50', 'T57', 'T66', 'E5', 'B5', 'E6', 'S50'):
    tb, tc = cal[c + '|taus']['db'], cal[c + '|taus']['dc']
    for x in ('sector',):
        cv = [(v[c][x]['db'], v[c][x]['dc']) for v in cal['stands'].values() if v[c][x]['pass']]
        rv = [(o[c]['mover|' + x][1], o[c]['mover|' + x][2]) for o in st.values() if o[c]['mover|' + x][0]]
        def rate(v, f): return sum(1 for a, b in v if f(a, b)) / len(v)
        e = lambda a, b: a > tb or b > tc
        pc, pr = rate(cv, e), rate(rv, e)
        se = math.sqrt(pc * (1 - pc) / len(rv) + pc * (1 - pc) / len(cv))
        bb = rate(cv, lambda a, b: a > tb), rate(rv, lambda a, b: a > tb)
        cc = rate(cv, lambda a, b: b > tc), rate(rv, lambda a, b: b > tc)
        def q(v, k, p):
            s = sorted(t[k] for t in v); return s[int(p * (len(s) - 1))]
        print(f"{c} {x}: calib {len(cv)} either {100*pc:.1f}% (b {100*bb[0]:.1f}, c {100*cc[0]:.1f}); run {len(rv)} either {100*pr:.1f}% "
              f"(b {100*bb[1]:.1f}, c {100*cc[1]:.1f}); z {(pr-pc)/se:.2f}; median db {q(cv,0,.5):.2f}/{q(rv,0,.5):.2f} "
              f"q90 db {q(cv,0,.9):.2f}/{q(rv,0,.9):.2f} median dc {q(cv,1,.5):.3f}/{q(rv,1,.5):.3f} q90 dc {q(cv,1,.9):.3f}/{q(rv,1,.9):.3f}")
