"""tracker #88: dry run of stepclass88 over #81's run list with SYNTHETIC scores. Not a reading of any essay.

Stands: #85's runs85.json (the 40 clause-grain runs of #81's corpus-metadata.json), with identical essay lists
merged as runs85.py merges them (33 stands); essay dates from the metadata's date_used; paragraphs per essay =
min(metadata paragraph total, 15), since no text was fetched (condition 3 cannot be applied). Every score below
is made up by a declared generator (seed 88088); the reader is named "SYNTHETIC (no reader)".

Generator (declared here, not taken from any protocol):
  each writer has a base place, height h ~ U(0.4, 0.8), departure d ~ U(0.5, 2.5);
  scenario "still": every essay of a writer sits at his base (the rule holds and every stand has landed);
  scenario "our way": an essay sits at base - (days since the writer's first essay) x (0.03 h, 0.3 d) / 30,
    floored at 0 (rule-like: inward and downward over time);
  scenario "random": each essay adds its own offset N(0, 0.10 h), N(0, 0.6 d) (signs at random);
  a paragraph's true place = its essay's place + N(0, 0.15 h), N(0, 0.5 d) (the paragraph mix);
  one read = true + N(0, 0.10 h), N(0, 0.4 d), height rounded to tenths in [0, 1], departure to whole steps in
    [0, 6]; words per paragraph ~ U{60..350}.
  Jitter sample: J = 50 paragraphs drawn by random.Random(1788).sample over the sorted paragraph ids, each read
  5 times; every other paragraph read once. (A stand-in: the draft's "alternating defender and opponent
  essays" is not specified enough to implement; see RESULTS.md.) The pooled re-read variance is taken at its
  one-sided 95% upper bound (df = 200).
[F1][E3] The jitter paragraphs are read five times, so rule A needs the reading of "read variance" for a
  paragraph read more than once. #85's draft states it at c718267 (§5.3 [E3]): the pooled variance, never a
  paragraph's own. The dry run declares repeat_variance='pooled' and says so; the module still requires it.
  [F2] Jitter completeness is computed from the sample. [E2] Rule B leaves out steps whose looks have fewer
  than two paragraphs and prints how many (none here at the 15-per-essay cap: every look has q >= 3).
Run: python3 -I records/runs/20261028-step-classing/dryrun88.py
tracker #88
"""
import hashlib
import importlib.util
import json
import os
import random
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
RUNS = os.path.join(os.path.dirname(HERE), '20261028-first-real-check', 'runs85.json')
META = os.path.join(os.path.dirname(HERE), '20261027-corpus-count', 'corpus-metadata.json')
ST85 = os.path.join(os.path.dirname(HERE), '20261028-first-real-check', 'signtest85.py')
META_SHA = '0f6d08b556f1554b7c78758d6b7d5e72f071201a2eb14c4f2495214ca91fc760'   # runs85.py PINS
SEED, J = 88088, 50
READER = 'SYNTHETIC (no reader)'


def _load(name, path):
    if name in sys.modules:
        return sys.modules[name]
    spec = importlib.util.spec_from_file_location(name, path)
    m = importlib.util.module_from_spec(spec)
    sys.modules[name] = m
    spec.loader.exec_module(m)
    return m


sc = _load('stepclass88', os.path.join(HERE, 'stepclass88.py'))


def inputs():
    got = hashlib.sha256(open(META, 'rb').read()).hexdigest()
    if got != META_SHA:
        sys.exit(f'STOP: corpus-metadata.json sha256 {got} != pinned {META_SHA}')
    R = json.load(open(RUNS, encoding='utf-8'))
    M = json.load(open(META, encoding='utf-8'))
    return R, {d['document_id']: d for d in M['documents']}, hashlib.sha256(open(RUNS, 'rb').read()).hexdigest()


def merged_runs(R):
    """runs85.py's merge: one stand per (writer, identical essay list), carrying all its clauses."""
    merged = {}
    for r in R['clause']:
        key = (r['writer'], tuple(r['essays']))
        merged.setdefault(key, {'writer': r['writer'], 'essays': list(r['essays']), 'subjects': []})
        merged[key]['subjects'].append(r['subject'])
    return list(merged.values())


def build(R, D, scenario, seed=SEED):
    rng = random.Random(seed)
    runs = merged_runs(R)
    writers = sorted({r['writer'] for r in runs})
    base = {w: (rng.uniform(0.4, 0.8), rng.uniform(0.5, 2.5)) for w in writers}
    docs = sorted({e for r in runs for e in r['essays']})
    first = {}
    for e in docs:
        w = D[e]['attribution'].lower()
        first[w] = min(first.get(w, D[e]['date_used']), D[e]['date_used'])
    pids = sorted(f'{e}#{j:02d}' for e in docs for j in range(min(D[e]['paragraphs'], 15)))
    jitter = set(random.Random(1788).sample(pids, J))
    essays = {}
    for e in docs:
        w = D[e]['attribution'].lower()
        if w not in base:
            raise SystemExit(f'STOP: {e} attribution {w} is not a run writer')
        h0, d0 = base[w]
        if scenario == 'our way':
            days = (sc._date(D[e]['date_used']) - sc._date(first[w])).days
            h0, d0 = max(0.0, h0 - 0.03 * days / 30), max(0.0, d0 - 0.3 * days / 30)
        elif scenario == 'random':
            h0, d0 = h0 + rng.gauss(0, 0.10), d0 + rng.gauss(0, 0.6)
        ps = []
        for j in range(min(D[e]['paragraphs'], 15)):
            pid = f'{e}#{j:02d}'
            ht, dt = h0 + rng.gauss(0, 0.15), d0 + rng.gauss(0, 0.5)
            n = 5 if pid in jitter else 1
            reads = [(min(1.0, max(0.0, round((ht + rng.gauss(0, 0.10)) * 10) / 10)),
                      float(min(6, max(0, round(dt + rng.gauss(0, 0.4)))))) for _ in range(n)]
            ps.append(sc.Paragraph(pid, reads, words=rng.randint(60, 350), planned_reads=n))
        essays[e] = sc.Essay(e, D[e]['date_used'], w, sc.side_of_writer(w), ps)
    stands = [sc.Stand(r['writer'], tuple(r['subjects']), [essays[e] for e in r['essays']]) for r in runs]
    jit = [p for e in essays.values() for p in e.paragraphs if p.pid in jitter]
    return stands, jit


def repro_summary():
    """The per-result pass/fail that repro88.py wrote (repro88-results.json); None if it has not been run."""
    path = os.path.join(HERE, 'repro88-results.json')
    if not os.path.exists(path):
        return None, 'repro88-results.json absent: run repro88.py first'
    res = json.load(open(path, encoding='utf-8'))
    good = sum(1 for v in res['results'].values() if v)
    return res['results'], f"read from repro88-results.json, written {res['written']} ({good} of {len(res['results'])})"


def main():
    R, D, runs_sha = inputs()
    print('tracker #88 | dryrun88.py | SYNTHETIC SCORES: no reader, no text, no real score; nothing here is a finding')
    print(f'inputs: runs85.json sha256 {runs_sha[:16]}...; corpus-metadata.json sha256 {META_SHA[:16]}... (pinned)')
    for scenario in ('still', 'our way', 'random'):
        stands, jit = build(R, D, scenario)
        pv = sc.jitter_upper_bound(jit)
        print('=' * 110)
        print(f'SYNTHETIC scenario "{scenario}" (seed {SEED}); stands {len(stands)}; jitter sample {len(jit)} '
              f'paragraphs x 5 reads (df {pv["df"]})')
        if scenario == 'still':
            rep, src = repro_summary()
            sc.step0_report(stands, reproduction=rep, signtest85_path=ST85, repeat_variance='pooled',
                            out=lambda s: print('SYNTHETIC step 0 |', s))
            print(f'SYNTHETIC step 0 | (reproduction {src}; Will has approved no ceiling: the proposed 1,300 would '
                  f'give a cap of min(ceil(1.15 x projected), 1,300))')
        kw = dict(jitter_paragraphs=jit, repeat_variance='pooled')
        gov = sc.direction_check(stands, READER, 'A', pv, 'A', **kw)
        beside = [sc.direction_check(stands, READER, rule, pv, rd, **kw)
                  for rule, rd in (('B', 'A'), ('A', 'B'), ('A', 'C'))]
        print("SYNTHETIC | rule A reading for paragraphs read more than once: 'pooled', as #85's draft states it "
              "(PROTOCOL-DRAFT §5.3 [E3], c718267) [F1]")
        for line in sc.report_direction(gov, beside):
            print('SYNTHETIC |', line)


if __name__ == '__main__':
    main()
