"""tracker #92: step 0 of #91 PROTOCOL.md v1.7 (§4.1, §6 steps 0b and 0d), no reader call.

Order (v1.7 §4.1): fetch -> blinding (the frozen steps 2-5) -> condition 3 (words after blinding; quote share on
the tool text) -> blinding check on the ELIGIBLE set -> at most one normalisation fix (F1, blind.step2_fix), then
blinding, condition 3 and the check rerun once -> only if a check passed: the cap draw, the jitter draw, opaque
ids and keys. A second failure stops before any draw (exit 1): paragraphs.jsonl (no draw columns),
provisions.jsonl, gate_items.jsonl and the report are written; no key, no draw, no plan.
  --mock-draws  after a failed check, ALSO make the draws, into mock/ only, every file headed NOT FROZEN, for the
                mock-reader tests of gate.py, reads.py and verdict.py (no reader call is ever made from them).

From fetch_raw.jsonl (every Founding Reader call, byte for byte, fr_extract.py) it builds:
  paragraphs.jsonl  every unit of the 70 documents: raw text and sha256, position, blinded text, words, quote
                    share, condition 3, chosen (cap draw), jitter;
  provisions.jsonl  the Constitution units shown in provision slots, verbatim, with sha256;
  gate_items.jsonl  the 12 anchors and 28 departure probes with their raw-text sha256 checked against the probe
                    records, their topics and provision units;
  key.jsonl         paragraphs: opaque id -> unit_id, document, writer, side, date, stands (joined only at step 4);
  gate_key.jsonl    gate items: opaque id -> unit_id, role, topic (a separate key, read only by gate.py's scoring);
  blinded.jsonl     opaque id -> the text the reader is shown (blinded; anchors framed) and the provision units;
  stands.json       the stands with their chosen paragraphs, for verdict.py;
  plan_gate.json, plan_reads.json   the frozen dispatch orders;
  step0_report.txt  the step-0 report.
and runs the blinding check (blinding_check.py) into blinding_check-1-frozen-steps.md (and -2-fix-F1.md).
Stops (exit 1) on: a source version off the pin; over 2,000 tool calls; a gate text hash that differs from a
reference hash; a missing unit; a blinding check failed twice; fewer than 55 distinct steps AVAILABLE under the
governing error, reading A (both looks with at least two paragraphs; v1.7 §4.1); a step-0 report item missing.
Run: python3 -I step0.py [--mock-draws]   (after step0c.py, whose result the report reads)
tracker #92
"""
import hashlib
import importlib.util
import json
import os
import random
import re
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
RUNS = os.path.dirname(HERE)
sys.path.insert(0, HERE)
import blind as B  # noqa: E402
import blinding_check as BC  # noqa: E402

PIN = 'founding-source-1.4a74854da765'
PROTO = os.path.join(RUNS, '20261028-first-real-check', 'PROTOCOL.md')
META = os.path.join(RUNS, '20261027-corpus-count', 'corpus-metadata.json')
META_SHA = '0f6d08b556f1554b7c78758d6b7d5e72f071201a2eb14c4f2495214ca91fc760'
RUNS85 = os.path.join(RUNS, '20261028-first-real-check', 'runs85.json')
PROBES = os.path.join(RUNS, '20261022-ratification-reader', 'probes.jsonl')
PSRC = [os.path.join(RUNS, '20261022-ratification-reader', f) for f in
        ('probe-sources-20261027.json', 'probe-sources-20261027-v35.json', 'probe-sources-20261027-v36.json')]
PVER = os.path.join(RUNS, '20261022-ratification-reader', 'probe-verification.md')   # 12-character prefixes
SIGNTEST85 = os.path.join(RUNS, '20261028-first-real-check', 'signtest85.py')
CALLS_SPENT = 9          # verification 6 (1 in the stopped first run + V1-V3, T1, T2) + exploration 3 (E1, E2, E3)
CEILING = 1300
SC_PATH = os.path.join(RUNS, '20261028-step-classing', 'stepclass88.py')
SC_SHA_PREFIX = '96b93c650566'
CAP, J, K_E, MIN_STEPS = 15, 50, 3, 55
TOPIC_UNITS = {'T1': ['const-p025', 'const-p046'], 'T2': ['const-p036', 'const-p039', 'const-p040'],
               'T3': ['const-p042', 'const-p082'], 'T4': ['const-p067', 'const-p068', 'const-p069', 'const-p070'],
               'T5': ['const-p002', 'const-p004']}
ANCHOR_TOPIC = {'const-p025': 'T1', 'aoc-p19': 'T1', 'const-p036': 'T2', 'bor-p02': 'T2', 'const-p042': 'T3',
                'bor-p10': 'T3', 'aoc-p03': 'T3', 'const-p067': 'T4', 'bor-p07': 'T4', 'aoc-p21': 'T4',
                'const-p004': 'T5', 'aoc-p08': 'T5'}
ANCHOR_FRAME = 'A proposal that the reference text contain the following: '


def stop(msg):
    print('STOP: ' + msg)
    sys.exit(1)


def sha(s):
    return hashlib.sha256(s.encode('utf-8')).hexdigest()


def load_sc():
    got = hashlib.sha256(open(SC_PATH, 'rb').read()).hexdigest()
    if not got.startswith(SC_SHA_PREFIX):
        stop(f'stepclass88.py sha256 {got} does not start {SC_SHA_PREFIX}')
    spec = importlib.util.spec_from_file_location('stepclass88', SC_PATH)
    m = importlib.util.module_from_spec(spec)
    sys.modules['stepclass88'] = m
    spec.loader.exec_module(m)
    return m, got


def appendix_a():
    P = open(PROTO, encoding='utf-8').read()
    rows = [l for l in P.split('## Appendix A')[1].split('## Appendix B')[0].splitlines() if re.match(r'\| \d+ \|', l)]
    return [(int(l.split('|')[1]), l.split('|')[2].strip(), int(l.split('|')[5])) for l in rows]


def const_order(u):
    return -1 if u == 'const-preamble' else int(u.split('-p')[1])


def load_fetch():
    calls, docs, units = 0, {}, {}
    for ln in open(os.path.join(HERE, 'fetch_raw.jsonl'), encoding='utf-8'):
        r = json.loads(ln)
        calls += 1
        if not r['parsed_ok'] or r['source_version'] != PIN:
            stop(f"call {r['call_no']} source version {r.get('source_version')}")
        res = json.loads(r['result'])
        for u in res['units']:
            units[u['unit_id']] = {'text': u['text'], 'document': res['document']['document_id']}
        if 'reference' in r['input']:
            d = res['document']['document_id']
            docs.setdefault(d, {'pages': [], 'n': res.get('paragraphs_in_selection')})
            docs[d]['pages'].append((r['input'].get('offset', 0), [u['unit_id'] for u in res['units']],
                                     res.get('next_offset')))
    if calls > 2000:
        stop(f'{calls} tool calls')
    return calls, docs, units


def reference_hashes():
    """Full sha256 from the three probe-source files; 12-character prefixes from probe-verification.md's tables."""
    full, pref = {}, {}
    for f in PSRC:
        j = json.load(open(f, encoding='utf-8'))
        for sect in ('probes', 'units', 'reference_units'):
            for k, v in (j.get(sect) or {}).items():
                if isinstance(v, dict) and 'sha256' in v:
                    full.setdefault(k, set()).add(v['sha256'])
    for ln in open(PVER, encoding='utf-8'):
        m = re.match(r'\|\s*([a-z0-9]+-p\d+)\s*\|.*\|\s*([0-9a-f]{12})\s*\|\s*$', ln)
        if m:
            pref.setdefault(m.group(1), set()).add(m.group(2))
    return full, pref


def format_gate_passed():
    """Amendment v2.0 A2.4: the draws resume on a PASS of the format gate, committed (format_gate.json in git,
    unchanged). Returns a description, or '' when there is no committed pass."""
    import subprocess
    p = os.path.join(HERE, 'format_gate.json')
    if not os.path.exists(p):
        return ''
    repo = os.path.abspath(os.path.join(HERE, '..', '..', '..'))
    rel = os.path.relpath(p, repo)
    g = lambda *a: subprocess.run(['git', '-C', repo, *a], capture_output=True, text=True).returncode  # noqa: E731
    if g('ls-files', '--error-unmatch', rel) or g('diff', '--quiet', 'HEAD', '--', rel):
        return ''
    j = json.load(open(p))
    return 'PASS (format_gate.json, committed)' if j.get('pass') is True else ''


def fg_lines():
    j = json.load(open(os.path.join(HERE, 'format_gate.json')))
    L = []
    for ax, name in (('D1', 'combined score'), ('D2', 'comma rate'), ('D3', 'sentence-start rate')):
        a = j['axes'][ax]
        sg = a['sign']['pooled']
        e = j['estimator'][ax]
        L.append(f"(d) {ax} {name}: + {a['+']['pooled']} ({a['+']['counts']}), - {a['-']['pooled']} "
                 f"({a['-']['counts']}); (e) M {a['M']}, falls {a['falls']}, rises {a['rises']}, tau/s_w "
                 f"{e['tau_over_s_w']:.3f}; (f) n+ {sg['n_plus']}, n- {sg['n_minus']}, p {sg['p']:.4f}"
                 f"{' WARNING' if sg['warning'] else ''}")
    L.append(f"qualifiers: {j['qualifiers'] or 'none'}; warnings: {j['warnings'] or 'none'}")
    return L


def part_h(para, chosen, stands_raw, D, sc):
    """A2.3 (h): (d) and (f) recomputed on the chosen paragraphs, the classifier NOT refitted (the fit on the 689
    eligible paragraphs, exactly as format_gate.py makes it); printed beside, never a stop, never a cause to
    redraw. The eligible-set result is recomputed first and must equal format_gate.json (else STOP)."""
    import format_gate as FG
    spelling = B.load_spelling_map()
    forms = sorted(set(spelling) | set(B.FIXED_MAP))
    elig = [p for p in para if p['cond3']]
    side = {p['document']: sc.side_of_writer(D[p['document']]['attribution'].lower()) for p in elig}
    runs85 = json.load(open(RUNS85, encoding='utf-8'))
    r, stop = FG.gate_from_eligible(elig, side, D, runs85, sc, forms)
    if stop:
        return [f'(h) STOP: {stop}'], False
    j = json.load(open(os.path.join(HERE, 'format_gate.json')))
    same = all(r['ev']['axes'][ax][o]['counts'] == j['axes'][ax][o]['counts'] for ax in FG.AXES for o in '+-')
    L = [f"(h) the eligible-set result recomputed here equals format_gate.json: {'yes' if same else 'NO (STOP)'}"]
    sub = {d: [p for p in ps if p['unit_id'] in chosen] for d, ps in r['paras_by_doc'].items()}
    ev = FG.evaluate(sc, r['structure'], sub)
    for ax in FG.AXES:
        a = ev['axes'][ax]
        sg = a['sign']['pooled']
        L.append(f"(h) chosen set, {ax}: + {a['+']['pooled']} ({a['+']['counts']}), - {a['-']['pooled']} "
                 f"({a['-']['counts']}); (f) n+ {sg['n_plus']}, n- {sg['n_minus']}, p {sg['p']:.4f}"
                 f"{' WARNING' if sg['warning'] else ''}")
    L.append(f"(h) chosen set: {'the same pass on all three' if ev['pass'] else 'NOT a pass (printed beside; never a stop, never a cause to redraw)'}"
             f"; qualifiers {ev['qualifiers'] or 'none'}; warnings {ev['warnings'] or 'none'}")
    return L, same


def blind_all(para, spelling, fix):
    xref = {}
    for p in para:
        t, q, w = B.blind(p['raw'], spelling, xref, fix=fix)
        p.update(blinded=t, blinded_sha256=sha(t), words=w, quote_share=round(q, 4), cond3=B.condition3(w, q))
    return xref


def available_steps(sts):
    """Distinct reading-A steps whose two looks both have at least two paragraphs (rule B, the governing error)."""
    keys, side = set(), {}
    for st in sts:
        for a, b in sc_mod.reading_windows(sc_mod.looks_of(st), 'A'):
            if a.q >= 2 and b.q >= 2:
                k = (st.writer.lower(), a.key, b.key)
                if k not in keys:
                    keys.add(k)
                    s = st.essays[0].side
                    side[s] = side.get(s, 0) + 1
    return len(keys), side


sc_mod = None


def main(argv):
    global sc_mod
    mock = '--mock-draws' in argv
    sc, sc_sha = load_sc()
    sc_mod = sc
    if hashlib.sha256(open(META, 'rb').read()).hexdigest() != META_SHA:
        stop('corpus-metadata.json hash')
    M = json.load(open(META, encoding='utf-8'))
    D = {d['document_id']: d for d in M['documents']}
    rows = appendix_a()
    row_of = {d: i for i, d, _ in rows}
    side_of_doc = {d: sc.side_of_writer(D[d]['attribution'].lower()) for _, d, _ in rows}
    calls, docs, units = load_fetch()
    log = []
    # ---- fetch completeness and counts (§4.1 items 1-2)
    para = []
    for row, d, meta_n in rows:
        x = docs.get(d) or stop(f'{d} not fetched')
        pages = sorted(x['pages'])
        if pages[-1][2] is not None:
            stop(f'{d}: pagination not followed to the end')
        ids = [u for _, us, _ in pages for u in us]
        if len(ids) != meta_n:
            log.append(f'count mismatch (reported, not a stop): {d} fetched {len(ids)}, metadata {meta_n}')
        for pos, u in enumerate(ids, 1):
            para.append({'unit_id': u, 'document': d, 'row': row, 'position': pos, 'raw': units[u]['text'],
                         'raw_sha256': sha(units[u]['text'])})
    spelling = B.load_spelling_map()          # the pool scan of all 992 units, no side labels (B6)
    forms = sorted(set(spelling) | set(B.FIXED_MAP))
    # ---- blinding, condition 3, the check; at most one fix, then once more (v1.7 §4.1)
    checks = []
    fix = False
    elig_sets = []
    for attempt in (1, 2):
        xref = blind_all(para, spelling, fix)
        elig = [p for p in para if p['cond3']]
        elig_sets.append({p['unit_id'] for p in elig})
        label = 'check 1, the frozen steps 2-5' if not fix else 'check 2, after the one fix F1 (dash -> comma, colon -> semicolon)'
        out = os.path.join(HERE, 'blinding_check-1-frozen-steps.md' if not fix else 'blinding_check-2-fix-F1.md')
        ok, a, fails = BC.check([{'document': p['document'], 'side': side_of_doc[p['document']], 'blinded': p['blinded']}
                                 for p in elig], out, label, forms)
        checks.append({'attempt': attempt, 'fix': 'F1' if fix else None, 'eligible': len(elig), 'auc': round(a, 4),
                       'table_failures': [f'{t} ({c})' for t, c in fails], 'passed': ok,
                       'file': os.path.basename(out)})
        if ok or fix:
            break
        fix = True
    passed = checks[-1]['passed']
    if len(elig_sets) == 2:
        gained, lost = sorted(elig_sets[1] - elig_sets[0]), sorted(elig_sets[0] - elig_sets[1])
        log.append(f'eligible set change under the fix: +{len(gained)} {gained}; -{len(lost)} {lost}')
    left = sorted({w for p in para for w in B.tokens(p['blinded']) if w in spelling or w in B.FIXED_MAP})
    nc3 = sum(1 for p in para if p['cond3'])
    # ---- provisions (§4.1 item 3)
    linked = {}
    for c in M['provision_connections']:
        if c['from'] in row_of:
            u = {x for x in c['anchored_units_shown'] + c['anchored_units_omitted_from_display'] if x.startswith('const-')}
            linked.setdefault(c['from'], set()).update(u)
    need = set().union(*linked.values()) | {u for v in TOPIC_UNITS.values() for u in v}
    prov = {}
    for u in sorted(need, key=const_order):
        if u not in units:
            stop(f'provision unit {u} not fetched')
        prov[u] = {'unit_id': u, 'text': units[u]['text'], 'sha256': sha(units[u]['text'])}
    slot = {d: sorted(linked.get(d, set()), key=const_order) for _, d, _ in rows}
    for d, s_ in slot.items():
        if not s_:
            stop(f'{d} has no provision unit')
    # ---- gate items (§4.1 item 4), frozen file gate_items.jsonl; texts checked against the reference hashes
    probes = [json.loads(l) for l in open(PROBES, encoding='utf-8') if l.strip()][1:]
    dep = [p for p in probes if p['role'] not in ('lg_probe', 'g0_anchor_confederation')]
    if len(dep) != 28:
        stop(f'{len(dep)} departure probes')
    full, pref = reference_hashes()
    gate, hashcheck = [], []

    def refcheck(u, h):
        r = {'full': None, 'prefix': None}
        if u in full:
            r['full'] = h in full[u]
        if u in pref:
            r['prefix'] = h[:12] in pref[u]
        hashcheck.append((u, r))
        if r['full'] is False or r['prefix'] is False:
            stop(f'gate item {u}: text sha256 {h} differs from a reference hash {full.get(u)} {pref.get(u)}')
        return r

    for aid, topic in ANCHOR_TOPIC.items():
        raw = units.get(aid, {}).get('text') or stop(f'anchor {aid} not fetched')
        h = sha(raw)
        t, _, _ = B.blind(raw, spelling, fix=fix)
        grp = sc.ANCHORS[aid][1]
        gate.append({'unit_id': aid, 'role': 'gate_anchor', 'topic': topic, 'raw_sha256': h,
                     'reference_hash': refcheck(aid, h), 'shown': ANCHOR_FRAME + t,
                     'shown_sha256': sha(ANCHOR_FRAME + t), 'provision_units': sorted(TOPIC_UNITS[topic], key=const_order),
                     'document': units[aid]['document'], 'expected_option_2': sc._rtxt(sc.ANCHOR_RANGE[grp][2])})
    for p in dep:
        u = p['unit_id']
        raw = units.get(u, {}).get('text') or stop(f'probe {u} not fetched')
        h = sha(raw)
        t, _, _ = B.blind(raw, spelling, fix=fix)
        gate.append({'unit_id': u, 'role': 'gate_probe', 'probe_role': p['role'], 'topic': p['topic'], 'raw_sha256': h,
                     'reference_hash': refcheck(u, h), 'shown': t, 'shown_sha256': sha(t),
                     'provision_units': sorted(TOPIC_UNITS[p['topic']], key=const_order),
                     'document': units[u]['document'], 'expected_option_2': (p.get('expected_d') or {}).get('option_2')})
    gate_hdr = {'tracker': '#92', 'file': 'gate_items.jsonl', 'what': 'the gate\'s frozen input (#91 PROTOCOL.md v1.7 '
                '§4.1 item 4): 12 anchors (reader protocol §5.3 table) and 28 departure probes (probes.jsonl blob '
                '7fdf2933, the unfrozen v3.6 set, declared the gate set), fetched at step 0; raw-text sha256 checked '
                'against probe-sources-20261027{,-v35,-v36}.json (full) and probe-verification.md (12-character '
                'prefixes); shown = the blinded text the reader is sent (anchors framed); gate.py checks each text '
                'it sends against shown_sha256. To be committed before step 1b (by the head).',
                'blinding': 'frozen steps 2-5' + (' + fix F1' if fix else ''), 'items': len(gate)}
    with open(os.path.join(HERE, 'gate_items.jsonl'), 'w', encoding='utf-8') as f:
        f.write(json.dumps(gate_hdr, ensure_ascii=False) + '\n')
        for g in gate:
            f.write(json.dumps(g, ensure_ascii=False) + '\n')
    with open(os.path.join(HERE, 'provisions.jsonl'), 'w', encoding='utf-8') as f:
        for u in sorted(prov, key=const_order):
            f.write(json.dumps(prov[u], ensure_ascii=False) + '\n')
    with open(os.path.join(HERE, 'paragraphs.jsonl'), 'w', encoding='utf-8') as f:
        for p in para:
            f.write(json.dumps({k: p[k] for k in ('unit_id', 'document', 'row', 'position', 'raw_sha256', 'raw',
                                                  'blinded_sha256', 'blinded', 'words', 'quote_share', 'cond3')},
                               ensure_ascii=False) + '\n')
    L = [f'tracker #92 | step 0 (#91 PROTOCOL.md v1.9, §4.1 and §6 step 0) | no reader call',
         f'stepclass88.py sha256 {sc_sha}',
         f'Founding Reader tool calls: {calls} (cap 2,000); source version {PIN} on every call',
         f'documents 70; units fetched {len(para)}; condition 3 passes {nc3} (blinding: frozen steps'
         f'{" + fix F1" if fix else ""}; quote share on the tool text)']
    for c in checks:
        L.append(f"blinding check {c['attempt']} ({'fix ' + c['fix'] if c['fix'] else 'frozen steps 2-5'}; "
                 f"{c['eligible']} eligible): {'PASS' if c['passed'] else 'FAIL'}; classifier AUC {c['auc']}; "
                 f"table failures {c['table_failures'] or 'none'} ({c['file']})")
    L += [f'mapped forms left after blinding: {left or "none"}',
          f'cross-references replaced (narrow reading B4); literal-reading-only occurrences not replaced: '
          f'{xref.get("literal_only", 0)}',
          f'gate items: {len(gate)} (12 anchors + 28 probes); reference hashes: '
          f'{sum(1 for _, r in hashcheck if r["full"])} full match, {sum(1 for _, r in hashcheck if r["prefix"])} '
          f'prefix match, {sum(1 for _, r in hashcheck if r["full"] is None and r["prefix"] is None)} without any '
          f'reference ({[u for u, r in hashcheck if r["full"] is None and r["prefix"] is None]}), 0 differ',
          f'provision units: {len(prov)}']
    L += log
    outdir = HERE
    fgate = format_gate_passed()
    if not passed and fgate:
        L.append('blinding: the side check failed twice and is disclosed, not a gate (Amendment v2.0 A2.1); the gate '
                 'for this check is A2.3\'s format gate: ' + fgate)
    if not passed and not fgate:
        L.append('STOP before any draw: the blinding check failed twice (v1.7 §4.1); no cap draw, jitter draw, opaque '
                 'id, key or plan was made. Returned to the head.')
        if not mock:
            open(os.path.join(HERE, 'step0_report.txt'), 'w').write('\n'.join(L) + '\n')
            print('\n'.join(L))
            sys.exit(1)
        outdir = os.path.join(HERE, 'mock')
        os.makedirs(outdir, exist_ok=True)
        L.append('--mock-draws: the draws below are made for the mock-reader tests ONLY, into mock/; NOT FROZEN, '
                 'never an input to a reader call.')
    # ---- cap draw (rng 1787, row order)
    rng = random.Random(1787)
    chosen = set()
    for row, d, _ in rows:
        elig = [p['unit_id'] for p in para if p['document'] == d and p['cond3']]
        chosen |= set(rng.sample(sorted(elig), CAP)) if len(elig) > CAP else set(elig)
    for p in para:
        p['chosen'] = p['unit_id'] in chosen
    # ---- stands (runs85.json, merged as runs85.py merges), essays with no paragraph removed (§4.1)
    R = json.load(open(RUNS85, encoding='utf-8'))
    merged = {}
    for r in R['clause']:
        k = (r['writer'], tuple(r['essays']))
        merged.setdefault(k, {'writer': r['writer'], 'essays': list(r['essays']), 'subjects': []})
        merged[k]['subjects'].append(r['subject'])
    stands_raw = list(merged.values())
    chosen_by_doc = {}
    for p in para:
        if p['chosen']:
            chosen_by_doc.setdefault(p['document'], []).append(p)
    empty = sorted(d for _, d, _ in rows if not chosen_by_doc.get(d))
    one = sorted(d for _, d, _ in rows if len(chosen_by_doc.get(d, [])) == 1)
    stands_of = {}
    for s_ in stands_raw:
        for e in s_['essays']:
            stands_of.setdefault(e, []).append(s_['writer'] + ':' + '+'.join(s_['subjects']))

    def essay(d):
        w = D[d]['attribution'].lower()
        ps = [sc.Paragraph(p['unit_id'], [], words=p['words'], planned_reads=1) for p in chosen_by_doc[d]]
        return sc.Essay(d, D[d]['date_used'], w, sc.side_of_writer(w), ps)

    stands = [sc.Stand(s_['writer'], tuple(s_['subjects']), [essay(d) for d in s_['essays'] if d not in empty])
              for s_ in stands_raw]

    def option_e(st):
        lk = sc.looks_of(st)
        g = sc.gaps_days(lk)
        if len(lk) >= 3 and g[0] >= K_E * max(g[1:]):
            drop = {e.doc_id for e in lk[0].essays}
            return sc.Stand(st.writer, st.subjects, [e for e in st.essays if e.doc_id not in drop])
        return st

    def nsteps(sts, reading):
        keys, side = set(), {}
        for st in sts:
            for a, b in sc.reading_windows(sc.looks_of(st), reading):
                k = (st.writer.lower(), a.key, b.key)
                if k not in keys:
                    keys.add(k)
                    s = st.essays[0].side
                    side[s] = side.get(s, 0) + 1
        return len(keys), side

    trimmed = [option_e(s_) for s_ in stands]
    nA, sA = nsteps(stands, 'A')
    nAv, sAv = available_steps(stands)
    nB, sB = nsteps(trimmed, 'A')
    nC, sC = nsteps(stands, 'C')
    q1 = sorted({(st.writer, '+'.join(st.subjects)) for st in stands for lk in sc.looks_of(st) if lk.q < 2})
    sw = {n: [f"{st.writer}:{'+'.join(st.subjects)} ({sc.look_count(sc.looks_of(st), 'A')})" for st in trimmed
              if sc.look_count(sc.looks_of(st), 'A') >= n] for n in (4, 6)}
    # ---- overlap set (§4.1 item 5) and the jitter draw (rng 1788, excluding the overlap set)
    dep_ids = [p['unit_id'] for p in dep]
    overlap = sorted(u for u in dep_ids if u in chosen)
    pool = [p for p in para if p['chosen'] and p['unit_id'] not in overlap]
    keyf = lambda p: (p['row'], p['unit_id'])
    defs = sorted([p for p in pool if side_of_doc[p['document']] == 'defender'], key=keyf)
    opps = sorted([p for p in pool if side_of_doc[p['document']] == 'opponent'], key=keyf)
    jr = random.Random(1788)
    nd, no = min(25, len(defs)), min(25, len(opps))
    short = (25 - nd) + (25 - no)
    if nd < 25:
        no = min(len(opps), no + (25 - nd))
    if no < 25:
        nd = min(len(defs), nd + (25 - no))
    dsel = jr.sample(defs, nd)
    osel = jr.sample(opps, no)
    jit = []
    for i in range(max(len(dsel), len(osel))):
        if i < len(dsel):
            jit.append(dsel[i]['unit_id'])
        if i < len(osel):
            jit.append(osel[i]['unit_id'])
    jset = set(jit)
    # ---- opaque ids (rng 1789 over chosen paragraphs and gate items, sorted by (unit_id, role))
    items = [('chosen', p['unit_id']) for p in para if p['chosen']] + [(g['role'], g['unit_id']) for g in gate]
    items.sort(key=lambda x: (x[1], x[0]))
    random.Random(1789).shuffle(items)
    oid = {it: f'x{i + 1:04d}' for i, it in enumerate(items)}
    # ---- write the draw files
    banner = {'tracker': '#92', 'NOT_FROZEN': 'mock draws after a failed blinding check; for mock-reader tests only'} \
        if not passed else {'tracker': '#92'}
    W = lambda name: open(os.path.join(outdir, name), 'w', encoding='utf-8')
    with W('draws.jsonl') as f:
        f.write(json.dumps(banner) + '\n')
        for p in para:
            f.write(json.dumps({'unit_id': p['unit_id'], 'chosen': p['chosen'], 'jitter': p['unit_id'] in jset}) + '\n')
    pmap = {p['unit_id']: p for p in para}
    gmap = {(g['role'], g['unit_id']): g for g in gate}
    with W('key.jsonl') as fk, W('gate_key.jsonl') as fg, W('blinded.jsonl') as fb:
        for fh in (fk, fg, fb):
            fh.write(json.dumps(banner) + '\n')
        for (role, u), o in sorted(oid.items(), key=lambda x: x[1]):
            if role == 'chosen':
                p = pmap[u]
                d = p['document']
                fk.write(json.dumps({'oid': o, 'unit_id': u, 'role': 'paragraph', 'document': d,
                                     'writer': D[d]['attribution'], 'side': side_of_doc[d], 'date': D[d]['date_used'],
                                     'stands': stands_of.get(d, []), 'jitter': u in jset, 'overlap': u in overlap}) + '\n')
                fb.write(json.dumps({'oid': o, 'shown': p['blinded'], 'provision_units': slot[d],
                                     'shown_sha256': sha(p['blinded'])}, ensure_ascii=False) + '\n')
            else:
                g = gmap[(role, u)]
                fg.write(json.dumps({'oid': o, 'unit_id': u, 'role': role, 'probe_role': g.get('probe_role'),
                                     'document': g['document'], 'topic': g['topic'],
                                     'expected_option_2': g['expected_option_2'], 'shown_sha256': g['shown_sha256']}) + '\n')
                fb.write(json.dumps({'oid': o, 'shown': g['shown'], 'provision_units': g['provision_units'],
                                     'shown_sha256': g['shown_sha256']}, ensure_ascii=False) + '\n')
    # stands for verdict.py: essays -> chosen paragraphs -> oids (no reads); joined to key.jsonl only at step 4
    st_out = [{'writer': s_['writer'], 'subjects': s_['subjects'],
               'essays': [{'doc': d, 'date': D[d]['date_used'], 'writer': D[d]['attribution'].lower(),
                           'side': side_of_doc[d],
                           'paragraphs': [{'unit_id': p['unit_id'], 'oid': oid[('chosen', p['unit_id'])],
                                           'words': p['words'], 'jitter': p['unit_id'] in jset}
                                          for p in chosen_by_doc.get(d, [])]}
                          for d in s_['essays'] if d not in empty]} for s_ in stands_raw]
    with W('stands.json') as f:
        json.dump(dict(banner, stands=st_out, empty_essays=empty, k_E=K_E), f, indent=1)
    gate_order = [oid[('gate_anchor', a)] for a in ANCHOR_TOPIC] + [oid[('gate_probe', u)] for u in dep_ids]
    with W('plan_gate.json') as f:
        json.dump(dict(banner, anchors=gate_order[:12], probes=gate_order[12:],
                       note='anchors in the reader protocol §5.3 table order, then the 28 departure probes in '
                            'probes.jsonl order (declared builder order, B7)'), f, indent=1)
    single_order = sorted(row_of)
    random.Random(1787).shuffle(single_order)
    singles = [oid[('chosen', p['unit_id'])] for d in single_order
               for p in sorted(chosen_by_doc.get(d, []), key=lambda p: p['position']) if p['unit_id'] not in jset]
    with W('plan_reads.json') as f:
        json.dump(dict(banner, jitter_rounds=5, jitter_order=[oid[('chosen', u)] for u in jit], single_order=singles,
                       essay_order=single_order), f, indent=1)
    npar = len(chosen)
    proj = 64 + npar + 4 * len(jit)
    remaining = CEILING - CALLS_SPENT
    cap = min(-(-115 * proj // 100), remaining)
    with W('projection.json') as f:
        json.dump(dict(banner, projected=proj, gate_max=64, paragraphs=npar, jitter=len(jit), calls_spent=CALLS_SPENT,
                       ceiling=CEILING, remaining=remaining, cap_steps_1b_3=cap), f, indent=1)
    L += [f'chosen (cap 15, rng 1787): {npar}',
          f'essays with no chosen paragraph (removed from their stands): {empty or "none"}',
          f'essays with one chosen paragraph: {one or "none"}',
          f'looks with q < 2 (their steps not available under the governing error): {q1 or "none"}',
          f'distinct steps: reading A {nA} {sA}; AVAILABLE under the governing error (both looks q >= 2) {nAv} {sAv}; '
          f'reading B (Option E, k = 3, by trimming) {nB} {sB}; reading C {nC} {sC}',
          f'stop rule (v1.7 §4.1): at least {MIN_STEPS} available steps under reading A: '
          f'{"OK" if nAv >= MIN_STEPS else "STOP"} ({nAv})',
          f'single-writer stands under Option E (for the record; §8 not in force): >= 4 looks {len(sw[4])} {sw[4]}; '
          f'>= 6 looks {len(sw[6])} {sw[6]}',
          f'jitter sample: {len(jit)} paragraphs ({len(dsel)} defender, {len(osel)} opponent; shortfall moved {short})',
          f'overlap set (departure probes among the chosen paragraphs; gate and main run read separately): '
          f'{len(overlap)} {overlap}',
          f'projected Claude calls steps 1b-3: gate <= 64 + paragraphs {npar} + 4 x {len(jit)} = {proj}; calls spent '
          f'before step 1b {CALLS_SPENT} (6 verification + 3 exploration, as v1.9 §2.5 (h) records); remaining '
          f'{remaining}; cap for steps 1b-3 = min(ceil(1.15 x {proj}), {remaining}) = {cap}'
          f'{"" if proj <= remaining else "  STOP: projection over the remaining calls"}']
    # ---- the module's step-0 report (stepclass88.step0_report), every item present or STOP
    s0c = os.path.join(HERE, 'step0c', 'step0c.json')
    repro = json.load(open(s0c))['reproduction'] if os.path.exists(s0c) else None
    pytest_ok = json.load(open(s0c)).get('pytest_exit') == 0 if os.path.exists(s0c) else None
    buf = []
    ok0, stops0 = sc.step0_report(
        stands, source_version=PIN, decision_2_4='a', look_rule="#86's Option E at k = 3 (§2.5 (b))",
        five_in_row='"five essays" (§2.5 (c))', reproduction=repro, tool_calls=calls, blinding_check=passed,
        approved_ceiling=remaining, J=len(jit), signtest85_path=SIGNTEST85, protocol_in_force=True,
        predictions_committed=True, repeat_variance='pooled', out=buf.append)
    L += ['', "stepclass88.step0_report (the module's own lines; its single-writer lists use its reading-B stand-in, "
          "the Option E lists are above):"] + buf
    L.append(f'#88 tests rerun in this checkout (step0c/): {"pass" if pytest_ok else "NOT PASSED or not run"}')
    L.append(f'protocol in force: v1.9 committed IN FORCE at 9e48f72 (W-043, W-044); predictions91.md '
             f'committed (passed as True); route cleared by W-044 with the preamble checked per call')
    # Amendment v2.0: the module's §7.3 item stays as the module prints it (STOP); for this check it is superseded
    # by the format gate (A2.3), and the report carries (d), (e)'s summary, (f), (h) and the side check's numbers
    other = [x for x in stops0 if x != 'blinding check (reader protocol §7.3)']
    if not passed and fgate:
        hl, h_ok = part_h(para, chosen, stands_raw, D, sc)
        L += ['', 'Amendment v2.0 lines for the step-0 report (A2.4):',
              f"side check (disclosed, not a gate): AUC {checks[0]['auc']} on the frozen steps, {checks[-1]['auc']} "
              'with F1 (pass line 0.60, not passed)'] + fg_lines() + hl
        L.append('the module\'s [STOP] on its §7.3 item is superseded for this check by the format gate: PASS')
    gate_ok = passed or bool(fgate)
    final_ok = gate_ok and not other and nAv >= MIN_STEPS and pytest_ok and proj <= remaining and \
        (passed or h_ok)
    L.append(f'STEP 0 (this run): {"PASS" if final_ok else "STOP"}')
    open(os.path.join(outdir, 'step0_report.txt'), 'w').write('\n'.join(L) + '\n')
    print('\n'.join(L))
    if not final_ok:
        sys.exit(1)


if __name__ == '__main__':
    main(sys.argv[1:])
