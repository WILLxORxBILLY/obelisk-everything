# REVIEW PROBE (tracker #92, starscream): run only from a COPY OUTSIDE the record, never inside this run folder: it reads the committed logs and writes files that hold per-step sizes, which the protocol keeps out of the record; some probes expect the reviewer's original file names.
# tracker #92 review probe 2: independent recount of the direction check from reads_log + key + paragraphs.
# Own code (does not import stepclass88 or verdict.py). Protocol §5.3, #58 A.1, W-042 rule B.
import json, math, os, sys, statistics as S, collections, datetime as dt
from scipy.stats import binom, chi2, spearmanr
R = sys.argv[1]
J = lambda f: [json.loads(l) for l in open(os.path.join(R, f))]
key = [k for k in J('key.jsonl') if 'oid' in k]
words = {p['unit_id']: int(p['words']) for p in J('paragraphs.jsonl')}
reads = collections.defaultdict(list)
for x in J('reads_log.jsonl'):
    assert x['final'] == 'read'
    reads[x['item'].split('#')[0]].append((x['parsed']['height'] / 10, x['parsed']['departure']))
# stands from the key alone
stand_docs = collections.defaultdict(lambda: collections.defaultdict(list))
docinfo = {}
for k in key:
    docinfo[k['document']] = (k['date'], k['writer'], k['side'])
    for s in k['stands']:
        stand_docs[s][k['document']].append(k['oid'])
def pmean(o, c): return sum(r[c] for r in reads[o]) / len(reads[o])
def looks(stand):
    by = collections.defaultdict(list)
    for d in stand_docs[stand]: by[docinfo[d][0]].append(d)
    return [(date, tuple(sorted(by[date]))) for date in sorted(by)]
def look_oids(stand, lk): return [o for d in lk[1] for o in stand_docs[stand][d]]
# pooled re-read variance from the jitter sample (5 reads each), upper bound chi2 on 4J df
jit = [o for o in reads if len(reads[o]) == 5]
assert len(jit) == 50
pv, pv_up = {}, {}
for c in (0, 1):
    ss = sum(S.variance([r[c] for r in reads[o]]) * 4 for o in jit); df = 4 * len(jit)
    pv[c] = ss / df; pv_up[c] = ss / chi2.ppf(0.05, df)
STEP = (0.1, 1.0)
def se(oids, c, rule):
    q = len(oids)
    if rule == 'B':
        if q < 2: return None
        return S.stdev([pmean(o, c) for o in oids]) / math.sqrt(q)
    return math.sqrt(sum(pv_up[c] / (len(reads[o]) * q * q) for o in oids))   # A.1, repeat_variance pooled
def windows(lks, reading):
    if reading == 'A': return list(zip(lks, lks[1:]))
    gaps = [(dt.date.fromisoformat(b[0]) - dt.date.fromisoformat(a[0])).days for a, b in zip(lks, lks[1:])]
    if reading == 'B':   # Option E k=3 as stepclass88 codes it (gap > 14 and >= 3 x longest later gap)
        if len(lks) >= 3 and gaps[0] >= 3 * max(gaps[1:]): lks = lks[1:]   # protocol §4 text (verdict.py option_e); stepclass88 reading B adds gaps[0] > 14
        return list(zip(lks, lks[1:]))
    return [w for w, g in zip(zip(lks, lks[1:]), gaps) if g <= 14]
def classify(rule='B', reading='A', z=1.96, floor=True, flip=None):
    seen, out = set(), []
    for st in sorted(stand_docs):
        writer = st.split(':')[0]
        for a, b in windows(looks(st), reading):
            k = (writer, a[1], b[1])
            if k in seen: continue
            seen.add(k)
            oa, ob = look_oids(st, a), look_oids(st, b)
            cls, dl = [], []
            avail = True
            for c in (0, 1):
                s1, s2 = se(oa, c, rule), se(ob, c, rule)
                if s1 is None or s2 is None: avail = False; break
                d = sum(pmean(o, c) for o in ob) / len(ob) - sum(pmean(o, c) for o in oa) / len(oa)
                t = z * math.sqrt(s1 * s1 + s2 * s2)
                if floor: t = max(t, STEP[c] / min(len(oa), len(ob)))
                cls.append(-1 if d < -t else (1 if d > t else 0)); dl.append((d, t))
            dw = S.mean(words[u] for u in [] ) if False else None
            mw = lambda oids: S.mean(words[next(k_['unit_id'] for k_ in key if k_['oid'] == o)] for o in oids)
            out.append(dict(writer=writer, stand=st, side=docinfo[a[1][0]][2], key=k, avail=avail, cls=cls, dl=dl,
                            dwords=(mw(ob) - mw(oa)) if avail else None, dates=(a[0], b[0])))
    return out
def verdict(steps):
    st = [s for s in steps if s['avail']]
    W = len(st); mv = [s for s in st if any(c != 0 for c in s['cls'])]
    M = len(mv); C = sum(1 for s in mv if all(c <= 0 for c in s['cls'])); V = M - C
    if M < 8: v = 'NO COUNT'
    elif V / M >= 0.5 and binom.sf(V - 1, W, 0.10) <= 0.01: v = 'AGAINST'
    elif C / M >= 0.75 and binom.sf(C - 1, M, 0.5) <= 0.05: v = 'WITH'
    else: v = 'UNDECIDED'
    return v, W, M, C, V, len(steps) - W
def show(name, steps):
    v = verdict(steps); print(f'{name:55s} {v[0]:9s} W={v[1]} M={v[2]} C={v[3]} V={v[4]} n/a={v[5]}')
    return v
if __name__ == '__main__':
    print('pooled re-read sd h %.4f (up %.4f), d %.4f (up %.4f)' % (math.sqrt(pv[0]), math.sqrt(pv_up[0]), math.sqrt(pv[1]), math.sqrt(pv_up[1])))
    ident_h = sum(1 for o in jit if len({r[0] for r in reads[o]}) == 1) / 50
    ident_d = sum(1 for o in jit if len({r[1] for r in reads[o]}) == 1) / 50
    ident_b = sum(1 for o in jit if len(set(reads[o])) == 1) / 50
    print('five identical: h %.0f%% d %.0f%% both %.0f%%' % (100 * ident_h, 100 * ident_d, 100 * ident_b))
    g = classify('B', 'A'); show('GOVERNING rule B reading A', g)
    for side in ('defender', 'opponent'): show(f'  side {side}', [s for s in g if s['side'] == side])
    show('  without Hamilton', [s for s in g if 'hamilton' not in s['writer']])
    show('  Hamilton only', [s for s in g if 'hamilton' in s['writer']])
    mv = [s for s in g if s['avail'] and any(s['cls'])]
    print('  moved by writer', collections.Counter(s['writer'] for s in mv))
    print('  moved by stand', collections.Counter(s['stand'] for s in mv))
    for nm, c in (('h', 0), ('d', 1)):
        m2 = [s for s in g if s['avail'] and s['cls'][c] != 0]
        f = sum(1 for s in m2 if s['cls'][c] < 0)
        print(f'  {nm}: moved {len(m2)} falls {f} rises {len(m2)-f}; bit p={binom.sf(f-1, len(m2), .5) if m2 else None:.3g}')
        print(f'  spearman {nm} vs dwords over moved:', round(spearmanr([s["dl"][c][0] for s in mv], [s['dwords'] for s in mv])[0], 3))
    for rule, rd in (('B', 'B'), ('B', 'C'), ('A', 'A'), ('A', 'B'), ('A', 'C')): show(f'beside rule {rule} reading {rd}', classify(rule, rd))
    W = 60
    print('P(X>=13; 60, .1) = %.5f ; P(X>=12; 60,.1) = %.5f ; P(X>=14)=%.5f' % (binom.sf(12, 60, .1), binom.sf(11, 60, .1), binom.sf(13, 60, .1)))
    print('min V for AGAINST at W=60:', min(v for v in range(61) if binom.sf(v - 1, 60, .1) <= .01))
    json.dump([dict(s, key=list(map(list, [s['key'][1], s['key'][2]]))) for s in g], open(os.path.join(os.path.dirname(os.path.abspath(__file__)), 'p2_steps.json'), 'w'), default=str, indent=0)
