"""tracker #85: the first real check re-scoped to the runs that exist (desk only).

Reads #81's corpus-metadata.json through #81's own count81.py (both sha256-checked), so the stands are
exactly #81's. Makes no tool call, no reader call, no web request. Prints:
  1. every candidate run (clause grain and section grain, W1 writer, omitted anchors counted, as #81's
     primary reading), with essays, dates, gaps, paragraphs, and the look count under three readings;
  2. the W-032 "five looks in a row" condition under its two open interpretations;
  3. the direction-check set and the single-writer sets at four and six looks;
  4. reader-call counts for each route, essay by essay, under three paragraph assumptions, converted to
     the reader protocol's declared budget units.

Run: python3 -I records/runs/20261028-first-real-check/runs85.py   (from the worktree root or anywhere)
Every rule below is declared in PROTOCOL-DRAFT.md §3-§5; the script only applies them.
"""
import hashlib
import importlib.util
import json
import math
import os
import sys
from collections import defaultdict

HERE = os.path.dirname(os.path.abspath(__file__))
C81 = os.path.join(os.path.dirname(HERE), '20261027-corpus-count')
PINS = {
    'count81.py': '822161b18614889859ffb5d99416023375dd3d08a5bf9becbe8489756c0e34d0',
    'corpus-metadata.json': '0f6d08b556f1554b7c78758d6b7d5e72f071201a2eb14c4f2495214ca91fc760',
}
for fn, want in PINS.items():
    got = hashlib.sha256(open(os.path.join(C81, fn), 'rb').read()).hexdigest()
    if got != want:
        sys.exit(f'STOP: {fn} sha256 {got} != pinned {want}')

_spec = importlib.util.spec_from_file_location('count81', os.path.join(C81, 'count81.py'))
c81 = importlib.util.module_from_spec(_spec)
_argv = sys.argv
sys.argv = [sys.argv[0]]          # count81 reads --small at import; keep it off
_spec.loader.exec_module(c81)
sys.argv = _argv
DOCS, ESS, SECMAP = c81.DOCS, c81.ESS, c81.SECMAP
M = c81.M
assert M['source_version'] == 'founding-source-1.4a74854da765'

# ---------------------------------------------------------------- declared rules (PROTOCOL-DRAFT §3-§4)
SETASIDE_K = 3          # reading B: first look set aside iff looks >= 3, gap1 > SETASIDE_FLOOR days
SETASIDE_FLOOR = 14     #   and gap1 >= K * max(later gaps)
BURST_D = 14            # reading C: a gap of more than D days is a silence; only looks inside bursts count
P_CAP = 15              # paragraphs per essay read at most (BLUR-STUDY §2's per-look cap, applied per essay)
P_PLAN = 6              # #43 / #64 planning figure, m = 6 paragraphs per look
ANCHORS = 8             # T1 const-p025, aoc-p19; T2 const-p036; T3 const-p042, aoc-p03, bor-p10; T5 const-p004, aoc-p08
TOPIC = {'const-p025': 'T1', 'const-p046': 'T1', 'const-p036': 'T2', 'const-p039': 'T2', 'const-p040': 'T2',
         'const-p042': 'T3', 'const-p082': 'T3', 'const-p067': 'T4', 'const-p068': 'T4', 'const-p069': 'T4',
         'const-p070': 'T4', 'const-p002': 'T5', 'const-p004': 'T5'}
NAMES = {'const-p025': 'taxing power', 'const-p004': 'apportionment, size of House', 'const-p036': 'armies',
         'const-p063': 'treaties and appointments', 'const-p042': 'necessary and proper',
         'const-p082': 'supremacy', 'const-p054': 'executive vesting and term', 'const-p002': 'House elections'}
# reader protocol v3.7 §10-§11 declared units (per LLM reader)
CAP_R1, CAP_R2 = 1400, 1750
TOK_IN_PER_CALL = 1.9e6 / 1235
TOK_OUT_PER_CALL = 0.7e6 / 1235
PRICES = {'Haiku 5.5 (reported, unverified)': (0.10, 0.50), 'Sonnet 5.5 (reported, unverified)': (2.0, 10.0)}

SHORT = {'publius (alexander hamilton)': 'Hamilton', 'publius (james madison)': 'Madison',
         'publius (john jay)': 'Jay', 'brutus': 'Brutus', 'cato': 'Cato', 'the federal farmer': 'Fed. Farmer'}


def short_doc(k):
    d = DOCS[k]
    s = {'federalist': 'F', 'brutus': 'B', 'cato': 'C', 'federal-farmer': 'FF'}.get(d['series'], k)
    return f"{s}{d['number']}" if d['number'] is not None else k


def looks_of(v):
    by = defaultdict(list)
    for e in v['essays']:
        by[ESS[e]].append(e)
    return [(dt, sorted(by[dt], key=lambda k: DOCS[k]['number'] or 0)) for dt in sorted(by)]


def reading_b(looks, gaps, k=SETASIDE_K, floor=SETASIDE_FLOOR):
    if len(looks) >= 3 and gaps[0] > floor and gaps[0] >= k * max(gaps[1:]):
        return looks[1:], True
    return looks, False


def bursts(looks, gaps, d=BURST_D):
    out, cur = [], [looks[0]]
    for lk, g in zip(looks[1:], gaps):
        if g > d:
            out.append(cur)
            cur = [lk]
        else:
            cur.append(lk)
    out.append(cur)
    return out


def describe(st, grain):
    rows = []
    for (w, sub), v in st.items():
        if v['looks'] < 2:
            continue
        lk = looks_of(v)
        g = v['gaps']
        b, setaside = reading_b(lk, g)
        bs = bursts(lk, g)
        cl = max(len(x) for x in bs)
        rows.append({
            'writer': w, 'W': SHORT.get(w, w), 'subject': sub, 'grain': grain,
            'section': SECMAP.get(sub, sub) if grain == 'unit' else sub,
            'looks': lk, 'gaps': g, 'A': len(lk), 'B': len(b), 'B_setaside': setaside,
            'C': cl, 'C_windows': sum(len(x) - 1 for x in bs), 'C_bursts': [len(x) for x in bs],
            'essays': v['essays'],
            'paras': sum(DOCS[e]['paragraphs'] for e in v['essays']),
            'flags': sorted({f for e in v['essays'] for f in DOCS[e]['flags']}),
            'B_k': {k: len(reading_b(lk, g, k)[0]) for k in (2, 3, 4, 5)},
            'B_floor': {f: len(reading_b(lk, g, SETASIDE_K, f)[0]) for f in (0, 7, 14, 21, 30)},
            'C_d': {d: max(len(x) for x in bursts(lk, g, d)) for d in (7, 14, 21, 30)},
        })
    rows.sort(key=lambda r: (-r['A'], r['W'], r['subject']))
    return rows


def five_in_row(n):
    # (i) five windows = six consecutive looks (the #29 measurement); (ii) five dated looks
    return ('yes' if n >= 6 else 'no') + '/' + ('yes' if n >= 5 else 'no')


def fmt_run(r):
    lk = '; '.join('+'.join(short_doc(e) for e in es) + ' ' + dt.isoformat() for dt, es in r['looks'])
    nm = NAMES.get(r['subject'], '')
    return (f"| {r['W']} | {r['subject']}{' (' + nm + ')' if nm else ''} | {r['section']} | {lk} | "
            f"{', '.join(map(str, r['gaps']))} | {r['A']} | {r['B']}{'*' if r['B_setaside'] else ''} | "
            f"{r['C']} | {five_in_row(r['A'])} | {five_in_row(r['B'])} | {five_in_row(r['C'])} | "
            f"{r['paras']} | {','.join(r['flags']) or '-'} |")


def main():
    U = describe(c81.stands(c81.subjects_b('unit'), c81.writer_w1), 'unit')
    S = describe(c81.stands(c81.subjects_b('section'), c81.writer_w1), 'section')
    print('tracker #85 | runs85.py | source_version', M['source_version'])
    print('pins ok:', ', '.join(f'{k} {v[:12]}' for k, v in PINS.items()))
    print(f'rules: B set aside first look iff looks>=3, gap1 > {SETASIDE_FLOOR} d and gap1 >= {SETASIDE_K} x max(later gaps); '
          f'C silence = gap > {BURST_D} days, count = longest burst; five-in-a-row shown as (i)/(ii) '
          '= (>=6 looks)/(>=5 looks)')
    hdr = ('| writer | clause | section | looks: essays and date | gaps (days) | A | B | C | 5-row A | 5-row B | '
           '5-row C | paragraphs (all) | flags |\n|---|---|---|---|---|---|---|---|---|---|---|---|---|')
    for name, rows in (('CLAUSE GRAIN (governing)', U), ('SECTION GRAIN (alternative)', S)):
        print('=' * 100)
        print(name, '- every stand with >= 2 looks:', len(rows))
        print(hdr)
        for r in rows:
            print(fmt_run(r))
        print('sensitivity of B to K (2,3,4,5), to the floor (0,7,14,21,30) and of C to D (7,14,21,30); '
              'stands with A>=3:')
        for r in rows:
            if r['A'] >= 3:
                print(f"   {r['W']} {r['subject']}: B_K {r['B_k']}  B_floor {r['B_floor']}  C {r['C_d']}")
        for k in (4, 6):
            for rd in ('A', 'B', 'C'):
                sel = [f"{r['W']}:{r['subject']}" for r in rows if r[rd] >= k]
                print(f'  >= {k} looks under {rd}: {len(sel)}  {sel}')

    # ---------------------------------------------------------------- direction-check set (clause grain)
    print('=' * 100)
    print('DIRECTION CHECK SET (clause grain, every stand with >= 2 looks under A; identical essay lists merged)')
    merged = {}
    for r in U:
        key = (r['writer'], tuple(r['essays']))
        if key in merged:
            merged[key]['subjects'].append(r['subject'])
        else:
            merged[key] = dict(r, subjects=[r['subject']])
    DS = list(merged.values())
    print('stands after merging identical essay lists:', len(DS), '(from', len(U), ')')
    for r in DS:
        if len(r['subjects']) > 1:
            print('  merged:', r['W'], r['subjects'])
    win_all, win_by_side = set(), defaultdict(set)
    side = lambda w: 'defender' if w.startswith('publius') else 'opponent'
    winsC = set()
    for r in DS:
        lk = r['looks']
        for a, b in zip(lk, lk[1:]):
            wk = (r['writer'], tuple(a[1]), tuple(b[1]))
            win_all.add(wk)
            win_by_side[side(r['writer'])].add(wk)
        for bu in bursts(lk, r['gaps']):
            for a, b in zip(bu, bu[1:]):
                winsC.add((r['writer'], tuple(a[1]), tuple(b[1])))
    raw = sum(r['A'] - 1 for r in DS)
    print(f'windows under A: {raw} summed over stands; {len(win_all)} distinct (a window in two stands counted once)')
    for s_, ws in sorted(win_by_side.items()):
        print(f'   {s_}: {len(ws)} distinct windows, writers {sorted({SHORT.get(w[0], w[0]) for w in ws})}')
    per_w = defaultdict(set)
    for w in win_all:
        per_w[SHORT.get(w[0], w[0])].add(w)
    print('   per writer:', {k: len(v) for k, v in sorted(per_w.items())})
    winsB = set()
    for r in DS:
        lkB, _ = reading_b(r['looks'], r['gaps'])
        for a, b in zip(lkB, lkB[1:]):
            winsB.add((r['writer'], tuple(a[1]), tuple(b[1])))
    print(f'windows under B: {len(winsB)} distinct; under C: {len(winsC)} distinct')

    core_st = [r for r in DS if r['A'] >= 4]
    core = sorted({e for r in core_st for e in r['essays']}, key=lambda k: (ESS[k], k))
    wide = sorted({e for r in DS for e in r['essays']} - set(core), key=lambda k: (ESS[k], k))
    print(f'core essays (stands with >= 4 looks under A): {len(core)}')
    sec_es = set()
    for r in S:
        sec_es.update(r['essays'])
    extra = sorted(sec_es - {e for r in DS for e in r['essays']}, key=lambda k: (ESS[k], k))
    print(f'section-grain alternative adds {len(extra)} essays: {[short_doc(e) for e in extra]}; '
          f"paragraphs all {sum(DOCS[e]['paragraphs'] for e in extra)}, cap15 "
          f"{sum(min(DOCS[e]['paragraphs'], P_CAP) for e in extra)}")
    # single-writer sets under the governing reading B
    sw = {}
    for k in (4, 6):
        for rd in ('A', 'B', 'C'):
            st = [r for r in DS if r[rd] >= k]
            es = set()
            for r in st:
                lk = {'A': r['looks'], 'B': reading_b(r['looks'], r['gaps'])[0],
                      'C': max(bursts(r['looks'], r['gaps']), key=len)}[rd]
                for _, e2 in lk:
                    es.update(e2)
            sw[(k, rd)] = (st, sorted(es, key=lambda x: (ESS[x], x)))
            print(f"single-writer set, >= {k} looks under {rd}: {len(st)} stands "
                  f"{['+'.join(r['subjects']) + ':' + r['W'] for r in st]}; {len(es)} essays as looks; "
                  f"paragraphs cap15 {sum(min(DOCS[e]['paragraphs'], P_CAP) for e in es)}, "
                  f"all {sum(DOCS[e]['paragraphs'] for e in es)}; looks {sum(r[rd] for r in st)}")
    print(f'widening essays (other stands, read once): {len(wide)}')

    def P(es, mode):
        f = {'all': lambda p: p, 'cap15': lambda p: min(p, P_CAP), 'm6': lambda p: min(p, P_PLAN)}[mode]
        return sum(f(DOCS[e]['paragraphs']) for e in es)

    print('essay by essay (id, date, writer, paragraphs; stands it belongs to):')
    member = defaultdict(list)
    for r in DS:
        for e in r['essays']:
            member[e].append('+'.join(r['subjects']))
    for tag, es in (('CORE', core), ('WIDE', wide)):
        for e in es:
            d = DOCS[e]
            print(f"   {tag} {short_doc(e):6s} {ESS[e].isoformat()} {SHORT.get(c81.writer_w1(d), d['attribution'])[:12]:12s} "
                  f"paras {d['paragraphs']:3d} cap15 {min(d['paragraphs'], P_CAP):2d}  stands {member[e]}")

    # ---------------------------------------------------------------- call counts
    print('=' * 100)
    print('READER CALLS (Claude reader R1 unless marked; second reader R2)')
    out = {}
    J = 50                                   # jitter subsample: paragraphs re-read 4 more times (5 reads)
    alld = core + wide
    for mode in ('cap15', 'all', 'm6'):
        Cc, Cw = P(core, mode), P(wide, mode)
        Call = Cc + Cw
        d = {}
        d['DIRECTION cheapest (R1): every paragraph once + J re-read 4 more'] = Call + 4 * J
        d['DIRECTION #58 as written (R1): core x5 + widening x1'] = 5 * Cc + Cw
        d['date probe A.3 (R1), every direction paragraph once'] = Call
        d['DIRECTION replicate by the second reader (R2), cheapest form'] = Call + 4 * J
        for k in (4, 6):
            st, es = sw[(k, 'B')]
            Cg = P(es, mode)
            Ng = Cg + ANCHORS
            d[f'--- single-writer stands >= {k} looks under B: stands'] = len(st)
            d[f'SW{k} paragraphs C_g'] = Cg
            d[f'SW{k} N_g = C_g + anchors'] = Ng
            d[f'SW{k} step 1 after direction (R1): 4 more reads of C_g + 5 reads of anchors'] = 4 * Cg + 5 * ANCHORS
            d[f'SW{k} steps 2-3 at m=8 (R1): 2 x 8.8 N_g'] = round(17.6 * Ng)
            d[f'SW{k} steps 2-3 at m=16 (R1): 2 x 17.6 N_g'] = round(35.2 * Ng)
            d[f'SW{k} R1 increment after direction, m=8'] = 4 * Cg + 5 * ANCHORS + round(17.6 * Ng)
            d[f'SW{k} R1 increment after direction, m=16'] = 4 * Cg + 5 * ANCHORS + round(35.2 * Ng)
            d[f'SW{k} Route 1 standalone as #50 counts it (22.6 N_g + C_g)'] = round(22.6 * Ng + Cg)
            d[f'SW{k} steps 4-5 (R2): C_g + 8(N_g + C_g) + 8 N_g + C_g'] = Cg + 8 * (Ng + Cg) + 8 * Ng + Cg
            d[f'SW{k} projection: fine reading at m=32, both axes, per reader (35.2 N_g)'] = round(35.2 * Ng)
        d['BOTH (R1): direction cheapest + date probe + SW4 increment m=8'] = (
            Call + 4 * J + Call + d['SW4 R1 increment after direction, m=8'])
        out[mode] = (Cc, Cw, d)
        print(f'--- paragraphs: {mode}  C_core={Cc}  C_wide={Cw}  all direction paragraphs={Call}')
        for k, v in d.items():
            print(f'   {k}: {v}')
    # present-reader averaging lower bound (jitter only), per look
    looks4 = sum(r['A'] for r in core_st)
    looks4B = sum(r['B'] for r in DS if r['B'] >= 4)
    looks6B = sum(r['B'] for r in DS if r['B'] >= 6)
    print(f'looks in core stands (A): {looks4}; looks in stands with >=4 under B: {looks4B}; >=6 under B: {looks6B}')
    for s_r in (0.05, 0.1):
        for b in (0.01, 0.03):
            per = math.ceil((s_r / b) ** 2)
            print(f'   averaging lower bound: per-read jitter {s_r}, bar {b}: >= {per} reads per look '
                  f'(-> >= {per * looks4B} calls on the >=4-look stands under B)')

    # ---------------------------------------------------------------- Set B (route 2)
    print('=' * 100)
    setb = [k for k, d in DOCS.items() if d['collection'] != 'foundational'
            and d['series'] is None and k in ESS]
    print('stand-alone works (series None, dated):')
    for k in sorted(setb):
        print(f"   {k} {DOCS[k]['attribution'][:40]} paras {DOCS[k]['paragraphs']} date {ESS[k]}")

    # ---------------------------------------------------------------- budget units
    print('=' * 100)
    print('BUDGET UNITS (reader protocol v3.7 §10-§11: calls per reader against caps R1 1,400 / R2 1,750;'
          ' tokens at the protocol\'s per-call ratio; dollars at its reported, unverified prices)')
    for mode in ('cap15', 'all', 'm6'):
        Cc, Cw, d = out[mode]
        lines = {
            'direction alone, cheapest order (R1)': (d['DIRECTION cheapest (R1): every paragraph once + J re-read 4 more'], 1),
            'direction alone, #58 as written (R1)': (d['DIRECTION #58 as written (R1): core x5 + widening x1'], 1),
            'date probe (R1)': (d['date probe A.3 (R1), every direction paragraph once'], 1),
            'single-writer checks at four looks, increment m=8 (R1)': (d['SW4 R1 increment after direction, m=8'], 2),
            'single-writer checks at six looks, increment m=8 (R1)': (d['SW6 R1 increment after direction, m=8'], 2),
            'both, R1': (d['BOTH (R1): direction cheapest + date probe + SW4 increment m=8'], 2),
            'single-writer checks at four looks, steps 4-5 (R2)': (d['SW4 steps 4-5 (R2): C_g + 8(N_g + C_g) + 8 N_g + C_g'], 2),
        }
        print(f'--- {mode}')
        for k, (v, mix) in lines.items():
            cap = CAP_R2 if 'R2' in k else CAP_R1
            tin = v * TOK_IN_PER_CALL
            tout = v * TOK_OUT_PER_CALL
            money = '; '.join(f'{nm}: ${(tin * pi + tout * po) / 1e6:.2f}' for nm, (pi, po) in PRICES.items())
            print(f'   {k}: {v} calls = {v / cap:.2f} x the cap ({cap}); ~{tin / 1e6:.2f}M in / {tout / 1e6:.2f}M out '
                  f'tokens at the single-passage ratio{" (mostly pairwise calls: input nearer x2)" if mix == 2 else ""}; {money}')
    json.dump({'tracker': '#85', 'clause': [{k: (v if k != 'looks' else [[dt.isoformat(), es] for dt, es in v]) for k, v in r.items()}
                          for r in U],
               'section_count': len(S), 'core_essays': core, 'wide_essays': wide,
               'calls': {m: {'C_core': o[0], 'C_wide': o[1], **o[2]} for m, o in out.items()}},
              open(os.path.join(HERE, 'runs85.json'), 'w'), indent=1, default=str)
    print('wrote runs85.json')


if __name__ == '__main__':
    main()
