#!/usr/bin/env python3
"""Group the later-work reader records into families of studies and write one compact dump per family.
usage: python3 -I lw_fam.py SCRATCH   -> SCRATCH/lw/fam/<KEY>.records.md, SCRATCH/lw/fam/plan.json"""
import json, re, sys, os, collections
S = sys.argv[1]
R = json.load(open(S + '/lw/records.json'))
FAM = [
 ('F01', 'the observer-composition studies', r'^observer-composition$', ['LN-20']),
 ('F02', 'the framework chain', r'^framework-20261223$', ['LN-15', 'LN-16']),
 ('F03', 'the entropy and geometry frontier', r'^entropy-geometric-frontier', ['LN-17']),
 ('F04', 'the joint acquisition frontier and the master unification', r'^(joint-acquisition-frontier|master-unification|primitive-closure|shared-evidence)$', ['LN-05', 'LN-24', 'LN-19', 'LN-23']),
 ('F05', 'the open exploration (Finster, Beal, lineage)', r'^open-exploration', ['LN-02', 'LN-21']),
 ('F06', 'relational origin and the studies built on it', r'^(relational-origin|dynamical-grounding|network-holonomy|apex-intrinsic|operational-geometry|site-binding|geometry-identifiability|cold-start|turn-closure|forced-joins|continuation|source-continuity|full-reuse|reuse-rigidity|elementary-action|noisy-acquisition|deterministic-acquisition|positive-receipt-certificate|forced-continuation)$', ['LN-29', 'LN-18']),
 ('F07', 'fork, Beal and the parity of reports', r'^(fork-beal|report-parity)$', ['LN-26']),
 ('F08', 'the paper frontier and the correspondences', r'^(paper-frontier|correspondences)$', ['LN-04', 'LN-11']),
 ('F09', 'integration and hidden return', r'^(integration|hidden-return)$', ['LN-12', 'LN-13']),
 ('F10', 'the shared boundary: the blueprint studies', r'^blueprint-', ['LN-28']),
 ('F11', 'the shared boundary: enactment, witness, turn, order, identity and the other foundation studies', r'^(enactment|execution-selection|f22-stopping|witness|turn|formation|participation|active-existence|order|orientation|derivation|encounter|parent-bit|five|accessibility|visibility|self-identification|two-ends|fixation|preservation|access|shared-boundary|receipts|identity|first-principles|parent-futures|active-self|shared-boundary-walkthrough)$', ['LN-28']),
 ('F12', 'the observable act, discovery and the small framework studies', r'^(observable-act|observable-loop|own-past|discovery-.*|goes-on|caught-out|which-class|sure-of|who-acts|in-place|start-fork|twins|price-count|midnight-audit|force-discovery)$', ['LN-10', 'LN-14', 'LN-25']),
 ('F13', 'the algorithm and language walkthroughs, the Beal pick-up and the shared base', r'^(algorithm-20261223|obl-20261223|beal-pickup-20261223|finster-20261230|deep-pass-20261222|recovery-20261228)$', ['LN-01', 'LN-03']),
 ('F14', 'the new lanes of 1 and 2 January (quaternionic descent, vacuum and continuum, multiscale geometry, protected quantum realization, non-abelian fusion, field acquisition)', r'^(quaternionic-descent)$', ['LN-06', 'LN-07', 'LN-08', 'LN-09', 'LN-22', 'LN-27']),
]
def top(r):
    p = r['_path']; m = re.match(r'new/([^/]+)', p)
    return m.group(1) if m else p.split('/')[0]
groups = collections.defaultdict(list)
for i, r in R.items():
    if r['_check'] != 'exact': continue
    t = top(r); key = 'F13'
    for k, _, rx, _ in FAM:
        if re.search(rx, t): key = k; break
    groups[key].append((i, r))
os.makedirs(S + '/lw/fam', exist_ok=True); plan = []
cut = lambda s, n: (s if len(s) <= n else s[:n] + ' […]')
for k, name, rx, cards in FAM:
    rs = groups[k]; rs.sort(key=lambda x: (x[1]['_path'], x[1]['_line']))
    readers = collections.Counter(i.split('-')[0] for i, _ in rs)
    L = [f'# Family {k}: {name}\n', f'{len(rs)} reader records, each checked word for word against its file at its commit. Cite a record as `[LW-<id>]`. The line under each id is the exact quote (cut here at 500 characters; `lw_show.py` prints it whole, with what the reader says it rests on).\n',
         'Digests of the earlier readers (pointers only, never sources): ' + ', '.join(f'`{S}/lw/rec/deep-pass-20261222/backfill-20261231/readers/{x}.md` ({n} records here)' for x, n in readers.most_common()) + '\n',
         'Cards of the new readers for this family (files after 02:15 UTC on 2 January): ' + ', '.join(f'`{S}/lw/cards/{c}.md`' for c in cards) + '\n']
    last = None
    for i, r in rs:
        if r['_path'] != last:
            L.append(f"\n## `{r['_path']}` (commit {r['_commit'][:10]})\n"); last = r['_path']
        L.append(f"- **LW-{i}** line {r['_line']} · {r.get('kind')} · status by the reader: {cut(' '.join((r.get('status') or 'none').split()), 170)}\n  > {cut(' '.join(r['claim'].split()), 500)}")
    open(f'{S}/lw/fam/{k}.records.md', 'w', encoding='utf8').write('\n'.join(L) + '\n')
    plan.append(dict(key=k, name=name, records=len(rs), cards=cards, bytes=os.path.getsize(f'{S}/lw/fam/{k}.records.md'), studies=sorted(set(top(r) for _, r in rs))))
    print(k, len(rs), 'records', os.path.getsize(f'{S}/lw/fam/{k}.records.md') // 1024, 'K', cards, name[:60])
json.dump(plan, open(S + '/lw/fam/plan.json', 'w'), indent=1)
