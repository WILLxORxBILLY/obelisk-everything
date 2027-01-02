# REVIEW PROBE (tracker #92, starscream): run only from a COPY OUTSIDE the record, never inside this run folder: it reads the committed logs and writes files that hold per-step sizes, which the protocol keeps out of the record; some probes expect the reviewer's original file names.
# tracker #92 review probe 3: sensitivity of the governing verdict (own code from p2_recount; no reader call)
import sys, os, math, collections, json
sys.argv = [sys.argv[0], sys.argv[1]]
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import p2_recount as P
from scipy.stats import binom
g = P.classify('B', 'A')
av = [s for s in g if s['avail']]
# margin of each step: max over coords of |delta|/t
def ratio(s): return max(abs(d) / t for d, t in s['dl'])
print('steps with |delta|/t in [0.9, 1.1]:', sorted(round(ratio(s), 3) for s in av if 0.9 <= ratio(s) <= 1.1))
mvA = [s for s in av if any(s['cls']) and not all(c <= 0 for c in s['cls'])]
print('against steps margin (ratio):', sorted(round(ratio(s), 3) for s in mvA))
# one class flip
print('one against step -> still: V=12 M=18 ->', 'AGAINST' if binom.sf(11, 60, .1) <= .01 else 'not AGAINST', 'p=%.4f' % binom.sf(11, 60, .1))
print('one still step -> against: V=14 p=%.4f' % binom.sf(13, 60, .1))
# z multiplier sweep
for z in (1.645, 1.8, 1.9, 1.95, 1.96, 1.97, 2.0, 2.05, 2.1, 2.25, 2.576):
    print('z=%.3f' % z, P.verdict(P.classify('B', 'A', z=z)))
print('no floor', P.verdict(P.classify('B', 'A', floor=False)))
# A.1 variants: point-estimate pooled variance instead of its upper bound
up = dict(P.pv_up); P.pv_up.update(P.pv)
print('rule A, pooled variance at its point estimate', P.verdict(P.classify('A', 'A')))
P.pv_up.update(up)
# leave one essay out (drop the essay's paragraphs from every stand; a look left empty disappears)
docs = sorted({d for st in P.stand_docs for d in P.stand_docs[st]})
saved = {st: dict(P.stand_docs[st]) for st in P.stand_docs}
changes = collections.Counter(); detail = []
for d in docs:
    for st in P.stand_docs:
        P.stand_docs[st] = {k: v for k, v in saved[st].items() if k != d}
    v = P.verdict(P.classify('B', 'A'))
    changes[v[0]] += 1
    if v[0] != 'AGAINST': detail.append((d, v))
for st in P.stand_docs: P.stand_docs[st] = saved[st]
print('leave-one-essay-out verdicts over', len(docs), 'essays:', dict(changes))
for x in detail: print('   drop', x)
# leave one paragraph out
oids = sorted(P.reads)
cnt = collections.Counter(); flips = []
for o in oids:
    for st in P.stand_docs:
        P.stand_docs[st] = {k: [x for x in v if x != o] for k, v in saved[st].items()}
        P.stand_docs[st] = {k: v for k, v in P.stand_docs[st].items() if v}
    v = P.verdict(P.classify('B', 'A'))
    cnt[v[0]] += 1
    if v[0] != 'AGAINST': flips.append((o, v[:5]))
for st in P.stand_docs: P.stand_docs[st] = saved[st]
print('leave-one-paragraph-out over', len(oids), 'paragraphs:', dict(cnt))
print('   first flips', flips[:8])
# Hamilton only
h = [s for s in g if 'hamilton' in s['writer']]
print('Hamilton only', P.verdict(h), 'p(V>=11;33,.1)=%.4f' % binom.sf(10, 33, .1))
# distinct looks behind the against steps
looks = collections.Counter()
for s in mvA:
    for lk in (s['key'][1], s['key'][2]): looks[lk] += 1
print('looks entering >1 against step:', {k: v for k, v in looks.items() if v > 1})
# within-look spread by side (paragraph means), q by side
for side in ('defender', 'opponent'):
    sds = {0: [], 1: []}; qs = []; rat = []
    for st in P.stand_docs:
        for lk in P.looks(st):
            oo = P.look_oids(st, lk)
            if P.docinfo[lk[1][0]][2] != side or len(oo) < 2: continue
            qs.append(len(oo))
            for c in (0, 1): sds[c].append(P.S.stdev([P.pmean(o, c) for o in oo]))
    rat = [ratio(s) for s in av if s['side'] == side]
    print(side, 'looks', len(qs), 'median q', P.S.median(qs), 'median within-look sd h %.3f d %.3f' % (P.S.median(sds[0]), P.S.median(sds[1])),
          'median step |delta|/t %.2f max %.2f' % (P.S.median(rat), max(rat)))
# all-step correlation (reviewer's diagnostic; not the protocol's line)
from scipy.stats import spearmanr
print('all available steps: spearman dh~dwords %.3f (p %.3f), dd~dwords %.3f' % (spearmanr([s['dl'][0][0] for s in av], [s['dwords'] for s in av])[0], spearmanr([s['dl'][0][0] for s in av], [s['dwords'] for s in av])[1], spearmanr([s['dl'][1][0] for s in av], [s['dwords'] for s in av])[0]))
mv = [s for s in av if any(s['cls'])]
print('moved steps: spearman dh~dwords p-value %.3f (n=%d)' % (spearmanr([s['dl'][0][0] for s in mv], [s['dwords'] for s in mv])[1], len(mv)))
# wobble share of paragraph spread under rule B, height
