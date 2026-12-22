"""tracker #88: reproduce the recorded made-up tables of #85 through stepclass88's classing, error rules A and B.

Desk only: no reader, no text, no real score. What each source gives and how it is reproduced:
- signtest85.py (fixed tables T1-T8 and Monte Carlo B1-B9). Its table generators are IMPORTED UNCHANGED: its
  main() is run with report() and mc() replaced by recorders, so the tables and generators are exactly its own.
  The fixed tables are already classed (signs per coordinate); each step is rebuilt as two looks of three
  paragraphs whose places differ by the step's signs (one unit) and whose spread is 0.001, so that classing
  under rule A and under rule B must return the same signs; then the verdict is compared with the recorded
  one. The B1-B9 generators produce signs only, so they exercise the verdict, not the classing: the full
  20,000 tables at seed 85085 are tallied through stepclass88.verdict and compared digit for digit with the
  recorded percentages; the first SUB tables of each are also rebuilt as paragraphs and classed under both
  rules, which must return the generator's signs.
- signtest85b.py: its constants and functions are taken from its own source (executed up to its first print);
  its tables are REGENERATED with its stated seed (85086) in its exact draw order, as paragraph-level reads,
  and classed by stepclass88 under rule A (its (i), jitter known) and rule B (its (ii)). The tallies must
  equal the recorded ones digit for digit; the first CROSS tables are also checked step by step against its
  own look()/cls() on a parallel stream.
- review-probe-probe_ownse.py and review-probe-probe_badreader.py: their stand lists come from their own
  source (executed up to their simulation loops); their tables are REGENERATED with their stated seeds (1 and
  7) in their exact draw order. Their stand order follows Python's string hashing (a set of clause ids), so a
  run is reproducible only within one process: the tallies are compared exactly with the probes' own sim()/
  run() in the same process at a reduced count, and with the recorded .out files within Monte Carlo error at
  the probes' default 400 tables. The ownse "own_t" lines (a t quantile) are neither rule and are not
  reproduced; probe_badreader recorded rule B only, so its rule A tallies are printed as new, not compared.
Run: python3 -I records/runs/20261028-step-classing/repro88.py  (about a few minutes)
tracker #88
"""
import contextlib
import datetime
import importlib.util
import io
import json
import math
import os
import random
import re
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
FRC = os.path.join(os.path.dirname(HERE), '20261028-first-real-check')
META = os.path.join(os.path.dirname(HERE), '20261027-corpus-count', 'corpus-metadata.json')
ST85 = os.path.join(FRC, 'signtest85.py')
ST85B = os.path.join(FRC, 'signtest85b.py')
OWNSE = os.path.join(FRC, 'review-probe-probe_ownse.py')
BADR = os.path.join(FRC, 'review-probe-probe_badreader.py')
SUB = 100        # tables per signtest85 generator rebuilt as paragraphs (both rules)
CROSS = 50       # signtest85b tables cross-checked step by step


def load(name, path):
    if name in sys.modules:
        return sys.modules[name]
    spec = importlib.util.spec_from_file_location(name, path)
    m = importlib.util.module_from_spec(spec)
    sys.modules[name] = m
    spec.loader.exec_module(m)
    return m


sc = load('stepclass88', os.path.join(HERE, 'stepclass88.py'))


def fmt(tally, reps):
    return ', '.join(f'{k} {100 * v / reps:.1f}%' for k, v in sorted(tally.items()))


def parse_tally(s):
    out = {}
    for part in s.split(','):
        part = part.strip()
        if part:
            k, v = part.rsplit(' ', 1)
            out[k] = float(v.rstrip('%'))
    return out


# ------------------------------------------------------------------------------------------------ helpers

D0 = datetime.date(1788, 1, 1)


def stands_from_signs(table):
    """Each signed step as its own stand: two essays one day apart, three paragraphs each, read once."""
    stands = []
    for i, w in enumerate(table):
        e = (-0.001, 0.0, 0.001)
        pa = [sc.Paragraph(f'a{i}-{j}', [(0.5 + e[j], 2.0 + e[j])]) for j in range(3)]
        pb = [sc.Paragraph(f'b{i}-{j}', [(0.5 + w['h'] + e[j], 2.0 + w['d'] + e[j])]) for j in range(3)]
        side = w.get('side', 'x')
        writer = str(w.get('writer', 'x'))
        ea = sc.Essay(f'w{i}a', D0, writer, side, pa)
        eb = sc.Essay(f'w{i}b', D0 + datetime.timedelta(days=1), writer, side, pb)
        stands.append(sc.Stand(writer, (f's{i}',), (ea, eb)))
    return stands


TINY = {'h': 1e-6, 'd': 1e-6}


def classed(stands, rule, pooled_var=TINY, steps=None):
    per = sc.classify_stands(stands, rule, pooled_var, 'A', steps)
    return sc._dedupe([s for _, cl in per for s in cl])


def sign_classes(table):
    return [sc.StepClass(w.get('writer', 'x'), w.get('side', 'x'), (i,), w['h'], w['d'], None, None, True, None)
            for i, w in enumerate(table)]


# ------------------------------------------------------------------------------------------------ signtest85

def signtest85_capture():
    st = load('signtest85', ST85)
    fixed, gens = [], []
    report, mc = st.report, st.mc
    d_reps, d_seed = st.mc.__defaults__

    def rec_report(name, table, expect):
        fixed.append((name.strip(), table, expect))
        return True

    def rec_mc(name, gen, reps=d_reps, seed=d_seed):
        gens.append((name, gen, reps, seed))
    st.report, st.mc = rec_report, rec_mc
    try:
        with contextlib.redirect_stdout(io.StringIO()):
            st.main()
    finally:
        st.report, st.mc = report, mc
    return st, fixed, gens


def signtest85_recorded():
    txt = open(os.path.join(FRC, 'signtest85-output.txt'), encoding='utf-8').read().splitlines()
    fixed, mcs, cur = {}, {}, None
    pat = re.compile(r'^\s*(T.+?): W=(\d+) M=(\d+) C=(\d+) V=(\d+) -> ([A-Z ]+?) \(n=W\)\s+\[([A-Z ]+?) if n=M\]'
                     r'\s+inward bit (pass|fail).*downward bit (pass|fail)')
    for line in txt:
        m = pat.match(line)
        if m:
            fixed[m.group(1).strip()] = {'W': int(m.group(2)), 'M': int(m.group(3)), 'C': int(m.group(4)),
                                         'V': int(m.group(5)), 'nW': m.group(6), 'nM': m.group(7),
                                         'inward': m.group(8) == 'pass', 'downward': m.group(9) == 'pass'}
        elif re.match(r'^B\d ', line):
            cur = line.strip()
            mcs[cur] = {}
        elif cur and line.strip().startswith('n=W (frozen):'):
            mcs[cur]['W'] = line.split(':', 1)[1].strip()
        elif cur and line.strip().startswith('n=M:'):
            mcs[cur]['M'] = line.split(':', 1)[1].strip()
    return fixed, mcs


def repro_signtest85(out=print):
    st, fixed, gens = signtest85_capture()
    rec_fixed, rec_mc = signtest85_recorded()
    results = {}
    out('signtest85 fixed tables (imported unchanged; rebuilt as paragraphs; rules A and B):')
    for name, table, expect in fixed:
        r = rec_fixed[name]
        stands = stands_from_signs(table)
        oks = []
        for rule in ('A', 'B'):
            cl = classed(stands, rule)
            same_signs = [(s.h, s.d) for s in cl] == [(w['h'], w['d']) for w in table]
            vW, vM, b = sc.verdict(cl, 'W'), sc.verdict(cl, 'M'), sc.bits(cl)
            ok = (same_signs and vW.name == r['nW'] and vM.name == r['nM'] and
                  (vW.W, vW.M, vW.C, vW.V) == (r['W'], r['M'], r['C'], r['V']) and
                  b == {'inward': r['inward'], 'downward': r['downward']} and
                  st.verdict(table, 'W')[0] == vW.name)
            oks.append(ok)
        results[f'signtest85 {name}'] = all(oks)
        out(f"  {name}: recorded {r['nW']} [n=M {r['nM']}] -> rule A {'ok' if oks[0] else 'MISMATCH'}, "
            f"rule B {'ok' if oks[1] else 'MISMATCH'}")
    # per-side verdicts through direction_check, T8
    t8 = [t for n, t, _ in fixed if n.startswith('T8 defenders')][0]
    for rule in ('A', 'B'):
        res = sc.direction_check(stands_from_signs(t8), 'synthetic', rule, TINY, jitter_complete=True)
        ok = (res['verdict'].name == rec_fixed['T8 defenders (43) all with, opponents (18) all against: pooled']['nW']
              and res['per_side']['defender'].name == rec_fixed['T8 stratum defender']['nW']
              and res['per_side']['opponent'].name == rec_fixed['T8 stratum opponent']['nW'])
        results[f'signtest85 T8 per side via direction_check, rule {rule}'] = ok
        out(f"  T8 per side via direction_check, rule {rule}: {res['verdict'].name}; defender "
            f"{res['per_side']['defender'].name}; opponent {res['per_side']['opponent'].name}: {'ok' if ok else 'MISMATCH'}")
    out(f'signtest85 Monte Carlo (generators imported unchanged; verdicts on signs, then {SUB} tables each as '
        'paragraphs under both rules):')
    for name, gen, reps, seed in gens:
        rng = random.Random(seed)
        tal = {'W': {}, 'M': {}}
        sub_ok = True
        for i in range(reps):
            t = gen(rng)
            cl = sign_classes(t)
            for nn in ('W', 'M'):
                v = sc.verdict(cl, nn).name
                tal[nn][v] = tal[nn].get(v, 0) + 1
            if i < SUB:
                stands = stands_from_signs(t)
                for rule in ('A', 'B'):
                    cr = classed(stands, rule)
                    if [(s.h, s.d) for s in cr] != [(w['h'], w['d']) for w in t] or \
                            sc.verdict(cr, 'W').name != sc.verdict(cl, 'W').name:
                        sub_ok = False
        rec = rec_mc[name]
        okW, okM = fmt(tal['W'], reps) == rec['W'], fmt(tal['M'], reps) == rec['M']
        results[f'signtest85 {name.split()[0]}'] = okW and okM and sub_ok
        out(f"  {name.split()[0]} (seed {seed}, {reps} tables): n=W {fmt(tal['W'], reps)} "
            f"[{'ok' if okW else 'MISMATCH vs ' + rec['W']}]; n=M [{'ok' if okM else 'MISMATCH'}]; "
            f"both-rules subsample {'ok' if sub_ok else 'MISMATCH'}")
    return results


# ------------------------------------------------------------------------------------------------ signtest85b

def signtest85b_env():
    src = open(ST85B, encoding='utf-8').read()
    head = src.split("\nprint('tracker #85 | signtest85b.py")[0]
    ns = {'__name__': 'signtest85b_head', '__file__': ST85B}
    exec(compile(head, ST85B, 'exec'), ns)
    seed = int(re.search(r'random\.Random\((\d+)\)', src).group(1))
    return ns, seed


def signtest85b_recorded():
    rec, cur = {}, None
    for line in open(os.path.join(FRC, 'signtest85b-output.txt'), encoding='utf-8'):
        m = re.match(r'^paragraph mix sd ([0-9.]+):', line)
        if m:
            cur = float(m.group(1))
            rec[cur] = {}
        elif cur is not None and '(i)' in line:
            rec[cur]['A'] = line.split(':', 1)[1].strip()
        elif cur is not None and '(ii)' in line:
            rec[cur]['B'] = line.split(':', 1)[1].strip()
    return rec


def _b_table(rng, sw, SR, Q, W):
    """One signtest85b table as paragraph-level stands, consuming the stream as its look() does."""
    stands = []
    for wi in range(W):
        h1, h2, d1, d2 = ([rng.gauss(0, sw) + rng.gauss(0, SR) for _ in range(Q)] for _ in range(4))
        pa = [sc.Paragraph(f'{wi}a{j}', [(h1[j], d1[j])]) for j in range(Q)]
        pb = [sc.Paragraph(f'{wi}b{j}', [(h2[j], d2[j])]) for j in range(Q)]
        ea = sc.Essay(f'{wi}a', D0, 'x', 'x', pa)
        eb = sc.Essay(f'{wi}b', D0 + datetime.timedelta(days=1), 'x', 'x', pb)
        stands.append(sc.Stand('x', (str(wi),), (ea, eb)))
    return stands


def repro_signtest85b(out=print, reps=None):
    ns, seed = signtest85b_env()
    SR, Q, STEP, W = ns['SR'], ns['Q'], ns['STEP'], ns['W']
    reps = ns['REPS'] if reps is None else reps
    steps = {'h': STEP, 'd': STEP}
    pv = {'h': SR * SR, 'd': SR * SR}
    rec = signtest85b_recorded()
    results = {}
    out(f'signtest85b (regenerated, seed {seed}, {reps} tables per mix; rule A = its (i), rule B = its (ii)):')
    for sw in sorted(rec):
        # step-by-step cross-check against its own look()/cls() on a parallel stream
        ns['SW'] = sw
        r1, r2 = random.Random(seed), random.Random(seed)
        cross_ok = True
        for _ in range(CROSS):
            stands = _b_table(r1, sw, SR, Q, W)
            ca, cb = classed(stands, 'A', pv, steps), classed(stands, 'B', pv, steps)
            for wi in range(W):
                h1, h2, d1, d2 = (ns['look'](r2, Q) for _ in range(4))
                theirs_a = (ns['cls'](h1, h2, 1, Q), ns['cls'](d1, d2, 1, Q))
                theirs_b = (ns['cls'](h1, h2, 2, Q), ns['cls'](d1, d2, 2, Q))
                if (ca[wi].h, ca[wi].d) != theirs_a or (cb[wi].h, cb[wi].d) != theirs_b:
                    cross_ok = False
        rng = random.Random(seed)
        tal = {'A': {}, 'B': {}}
        for _ in range(reps):
            stands = _b_table(rng, sw, SR, Q, W)
            for rule in ('A', 'B'):
                v = sc.verdict(classed(stands, rule, pv, steps), 'W').name
                tal[rule][v] = tal[rule].get(v, 0) + 1
        for rule in ('A', 'B'):
            got = fmt(tal[rule], reps)
            ok = (got == rec[sw][rule]) if reps == ns['REPS'] else None
            results[f'signtest85b mix {sw} rule {rule}'] = bool(ok) and cross_ok
            out(f"  mix {sw} rule {rule}: {got}  "
                f"[{'ok' if ok else ('not compared (reduced count)' if ok is None else 'MISMATCH vs ' + rec[sw][rule])}]"
                f"; step-by-step vs its cls() on {CROSS} tables {'ok' if cross_ok else 'MISMATCH'}")
    return results


# ------------------------------------------------------------------------------------------------ review probes

def probe_env():
    argv = sys.argv
    try:
        sys.argv = [OWNSE, META, ST85]
        src = open(OWNSE, encoding='utf-8').read()
        head = src.split('R = int(sys.argv[3])')[0]
        ns = {'__name__': 'probe_ownse_head'}
        buf = io.StringIO()
        with contextlib.redirect_stdout(buf):
            exec(compile(head, OWNSE, 'exec'), ns)
        ns['_first_line'] = buf.getvalue().strip()
        bsrc = open(BADR, encoding='utf-8').read()
        bhead = bsrc.split('for off in (0.0')[0]
        bns = {'__name__': 'probe_badreader_head'}
        sys.argv = [BADR, META, ST85, OWNSE]
        exec(compile(bhead, BADR, 'exec'), bns)
    finally:
        sys.argv = argv
    return ns, bns


def _probe_stands(D, stands, vals_for_look):
    """Paragraph-level stands in the probe's stand order; vals_for_look(key, li, lk) -> {'h': [...], 'd': [...]}."""
    out = []
    for key, lks in stands.items():
        essays = []
        for li, lk in enumerate(lks):
            v = vals_for_look(key, li, lk)
            pos = 0
            for e in lk:
                n = min(D[e]['paragraphs'], 15)
                ps = [sc.Paragraph(f'{e}-{j}', [(v['h'][pos + j], v['d'][pos + j])]) for j in range(n)]
                pos += n
                essays.append(sc.Essay(e, D[e]['date_used'], key[0], sc.side_of_writer(key[0]), ps))
        out.append(sc.Stand(key[0], (), essays))
    return out


def my_ownse(ns, sw, p_move, delta, reps, seed=1):
    D, stands, SR, STEP = ns['D'], ns['stands'], ns['SR'], ns['STEP']
    rng = random.Random(seed)
    steps, pv = {'h': STEP, 'd': STEP}, {'h': SR * SR, 'd': SR * SR}
    tal = {'A': {}, 'B': {}}
    for _ in range(reps):
        tru = {}

        def vals(key, li, lk):
            if li == 0:
                tru.clear()
                tru.update(h=0.0, d=0.0)
            for c in ('h', 'd'):
                if li > 0 and rng.random() < p_move:
                    tru[c] += rng.choice((-1, 1)) * delta
            q = sum(min(D[e]['paragraphs'], 15) for e in lk)
            return {c: [tru[c] + rng.gauss(0, sw) + rng.gauss(0, SR) for _ in range(q)] for c in ('h', 'd')}
        st_list = _probe_stands(D, stands, vals)
        for rule in ('A', 'B'):
            cl = classed(st_list, rule, pv, steps)
            assert len(cl) == 61
            v = sc.verdict(cl, 'W').name
            tal[rule][v] = tal[rule].get(v, 0) + 1
    return {r: fmt(t, reps) for r, t in tal.items()}


def my_badreader(bns, off, reps, seed=7, rules=('A', 'B')):
    D, stands, SR, SW, STEP = bns['D'], bns['stands'], bns['SR'], bns['SW'], bns['STEP']
    rng = random.Random(seed)
    steps, pv = {'h': STEP, 'd': STEP}, {'h': SR * SR, 'd': SR * SR}
    tal = {r: {} for r in rules}
    for _ in range(reps):
        eoff = {e: {'h': rng.gauss(0, off), 'd': rng.gauss(0, off)} for e in D}

        def vals(key, li, lk):
            v = {}
            for c in ('h', 'd'):
                vs = []
                for e in lk:
                    vs += [eoff[e][c] + rng.gauss(0, SW) + rng.gauss(0, SR) for _ in range(min(D[e]['paragraphs'], 15))]
                v[c] = vs
            return v
        st_list = _probe_stands(D, stands, vals)
        for rule in rules:
            v = sc.verdict(classed(st_list, rule, pv, steps), 'W').name
            tal[rule][v] = tal[rule].get(v, 0) + 1
    return {r: fmt(t, reps) for r, t in tal.items()}


def within_mc(got, rec, reps, z=4.5, floor=1.0):
    g, r = parse_tally(got), parse_tally(rec)
    for k in set(g) | set(r):
        p = max(r.get(k, 0.0), g.get(k, 0.0)) / 100
        tol = max(floor, z * 100 * math.sqrt(2 * p * (1 - p) / reps))
        if abs(g.get(k, 0.0) - r.get(k, 0.0)) > tol:
            return False
    return True


def ownse_recorded():
    rec = {}
    for line in open(OWNSE.replace('.py', '.out'), encoding='utf-8'):
        m = re.match(r'^NULL \(all still\) mix ([0-9.]+) se=(\w+): (.*)$', line)
        if m:
            rec[(float(m.group(1)), 0.0, 0.0, m.group(2))] = m.group(3).strip()
        m = re.match(r'^RULE FALSE random-sign walk p=([0-9.]+) step=([0-9.]+) mix ([0-9.]+) se=(\w+): (.*)$', line)
        if m:
            rec[(float(m.group(3)), float(m.group(1)), float(m.group(2)), m.group(4))] = m.group(5).strip()
    return rec


def badreader_recorded():
    rec = {}
    for line in open(BADR.replace('.py', '.out'), encoding='utf-8'):
        m = re.match(r'^still writers, reader essay-level offset sd ([0-9.]+): (.*)$', line)
        if m:
            rec[float(m.group(1))] = m.group(2).strip()
    return rec


def repro_probes(out=print, reps=400, exact_reps=40):
    ns, bns = probe_env()
    results = {}
    first = open(OWNSE.replace('.py', '.out'), encoding='utf-8').readline().strip()
    results['probe_ownse stand list'] = ns['_first_line'] == first
    out(f"probe_ownse stands (its own code): '{ns['_first_line']}' "
        f"[{'ok' if results['probe_ownse stand list'] else 'MISMATCH vs ' + first}]")
    rec = ownse_recorded()
    configs = sorted({k[:3] for k in rec})
    out(f'probe_ownse (regenerated, seed 1): exact vs its sim() in-process at {exact_reps} tables; '
        f'vs the recorded .out within Monte Carlo error at {reps}:')
    for sw, p, dl in configs:
        small = my_ownse(ns, sw, p, dl, exact_reps)
        full = my_ownse(ns, sw, p, dl, reps)
        for rule, mode in (('A', 'jit'), ('B', 'own')):
            theirs = ns['sim'](sw, p, dl, mode, exact_reps)
            ex = small[rule] == theirs
            mc_ok = within_mc(full[rule], rec[(sw, p, dl, mode)], reps)
            results[f'probe_ownse mix {sw} p={p} step={dl} rule {rule}'] = ex and mc_ok
            out(f"  mix {sw} p={p} step={dl} rule {rule} (se={mode}): {full[rule]}  recorded {rec[(sw, p, dl, mode)]}  "
                f"[exact {'ok' if ex else 'MISMATCH'}; MC {'ok' if mc_ok else 'OUTSIDE'}]")
    brec = badreader_recorded()
    out(f'probe_badreader (regenerated, seed 7; rule B recorded; rule A new):')
    for off in sorted(brec):
        small = my_badreader(bns, off, exact_reps, rules=('B',))
        theirs = bns['run'](off, reps=exact_reps)
        full = my_badreader(bns, off, reps)
        ex = small['B'] == theirs
        mc_ok = within_mc(full['B'], brec[off], reps)
        results[f'probe_badreader offset {off} rule B'] = ex and mc_ok
        out(f"  offset {off} rule B: {full['B']}  recorded {brec[off]}  [exact {'ok' if ex else 'MISMATCH'}; "
            f"MC {'ok' if mc_ok else 'OUTSIDE'}]   rule A (new, not recorded): {full['A']}")
    return results


def main():
    print('tracker #88 | repro88.py | made-up tables of #85 through stepclass88; no reader, no real score')
    print(f'python {sys.version.split()[0]}')
    res = {}
    res.update(repro_signtest85())
    res.update(repro_signtest85b())
    res.update(repro_probes())
    bad = [k for k, v in res.items() if not v]
    print(f'reproduced {len(res) - len(bad)} of {len(res)}' + (f'; FAILED: {bad}' if bad else ''))
    stamp = datetime.datetime.now(datetime.timezone.utc).strftime('%Y-%m-%dT%H:%M:%SZ')
    with open(os.path.join(HERE, 'repro88-results.json'), 'w', encoding='utf-8') as f:
        json.dump({'tracker': '#88', 'written': stamp, 'python': sys.version.split()[0], 'results': res}, f, indent=1)
    return res


if __name__ == '__main__':
    main()
