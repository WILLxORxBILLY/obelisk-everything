#!/usr/bin/env python3
"""Apply the packages of the later work (24 December 2026 to 2 January 2027) to the parts of version 5, and build step 3.19.
Each run starts from the snapshot bw/t/v6/base/ (the final parts of version 5) and writes the parts of version 6 to bw/t/v5/
(the folder that the assemble step reads), with the new part B8.md (step 3.19).
Only packages with a checker's result go in. Order: corrections of every package, then additions, then v6/overrides.json.
usage: t_apply6.py [--dry]"""
import json, os, sys, re, collections
S = '/tmp/claude-0/s/359679107335/scratchpad'; V6 = S + '/bw/t/v6'; W = S + '/bw/t/v5'; O = S + '/lw/out'
dry = '--dry' in sys.argv
THEMES = [('LWA', 'Progress: does a next step happen?'), ('LWB', 'Source identity, the witness, the record and history'), ('LWC', 'The relative sign'),
          ('LWD', 'The measure: weights and order'), ('LWE', 'The join: do the supplies hold together?'), ('LWF', 'Recorded answers and the status of the premises'),
          ('LWG', 'Results outside the four parts, and corrections')]
FAMS = [('F11', 'The shared boundary: enactment, witness, turn, order, identity'), ('F10', 'The shared boundary: the blueprint studies'), ('F06', 'Relational origin and the studies built on it'),
        ('F01', 'Observer composition'), ('F02', 'The framework chain'), ('F12', 'The observable act, discovery and the small framework studies'),
        ('F13', 'The walkthroughs of the algorithm and the language, the Beal pick-up, the shared base'), ('F04', 'The joint acquisition frontier and the master unification'),
        ('F09', 'Integration and hidden return'), ('F08', 'The paper frontier and the correspondences'), ('F03', 'The entropy and geometry frontier'),
        ('F07', 'Fork, Beal and the parity of reports'), ('F05', 'The open exploration: Finster, Beal, lineage'), ('F14', 'The new lanes of 1 and 2 January')]
KEYS = [k for k, _ in THEMES] + [k for k, _ in FAMS] + ['MAIN']
PARTS = ['A1', 'A2a', 'A2b', 'A2c', 'B1', 'B2', 'B3', 'B4', 'B5', 'B6', 'B7', 'C1', 'C2', 'C2b', 'C3', 'C4']
text = {p: open(f'{V6}/base/{p}.md', encoding='utf8').read() for p in PARTS}
OV = {}
if os.path.exists(V6 + '/overrides.json'):
    for o in json.load(open(V6 + '/overrides.json', encoding='utf8')): OV[(o['package'], o.get('kind', 'replacement'), o['index'])] = o
packs = {}; waiting = []
for k in KEYS:
    wf, vf = f'{O}/{k}.changes.json', f'{O}/{k}.verify.json'
    if not os.path.exists(wf): continue
    if not os.path.exists(vf): waiting.append(k); continue
    packs[k] = (json.load(open(wf, encoding='utf8')), json.load(open(vf, encoding='utf8')))
applied = []; notapplied = []
def part_of(p):
    p = (p or '').strip().replace('.md', '')
    return p if p in text else None
def faults(v, kind): return {f['index']: f for f in v.get('faults', []) if f.get('entry_kind') == kind and isinstance(f.get('index'), int)}
for phase in ('correction', 'addition'):
    for k, (w, v) in packs.items():
        F = faults(v, 'replacement')
        for i, r in enumerate(w.get('replacements', [])):
            if r.get('kind') != phase: continue
            rec = dict(package=k, index=i, part=r.get('part'), kind=phase, reason=(r.get('reason') or '')[:300])
            old, new = r.get('old', ''), r.get('new', ''); f = F.get(i); o = OV.get((k, 'replacement', i))
            if f:
                rec['checker'] = f.get('verdict'); rec['checker_reason'] = (f.get('reason') or '')[:400]
                if f.get('verdict') == 'drop': rec['why'] = 'dropped by the checker'; notapplied.append(rec); continue
                if f.get('new_text'): new = f['new_text']
            if o:
                rec['cross_check'] = o.get('why', '')
                if o.get('skip'): rec['why'] = 'left out by the cross-check: ' + o.get('why', ''); notapplied.append(rec); continue
                old, new = o.get('old', old), o.get('new', new)
            part = part_of(r.get('part'))
            if not part: rec['why'] = 'no such part'; notapplied.append(rec); continue
            if part in ('B6', 'B7') or (part == 'A1' and k != 'MAIN'): rec['why'] = 'this part takes no replacement from this package'; rec['new'] = new; notapplied.append(rec); continue
            n = text[part].count(old) if old.strip() else 0
            if n != 1: rec['why'] = f'old text occurs {n} times'; rec['old'] = old[:240]; rec['new'] = new; notapplied.append(rec); continue
            if phase == 'addition' and not new.startswith(old): rec['why'] = 'an addition that does not start with its old text'; rec['new'] = new; notapplied.append(rec); continue
            if old == new: rec['why'] = 'no change'; notapplied.append(rec); continue
            text[part] = text[part].replace(old, new); rec['new'] = new[:200]; applied.append(rec)
# the digests, with the checkers' corrections
dig = {}; digbad = []
for k, (w, v) in packs.items():
    d = (w.get('digest') or '').strip()
    for j, f in enumerate(v.get('digest_faults', [])):
        o = OV.get((k, 'digest_fault', j))
        if o and o.get('skip'): continue
        old, new = f.get('old', ''), f.get('new', '')
        if o: old, new = o.get('old', old), o.get('new', new)
        if old.strip() and d.count(old) == 1: d = d.replace(old, new)
        else: digbad.append(dict(package=k, kind='digest fault', index=j, why=f'old text occurs {d.count(old) if old.strip() else 0} times', old=old[:200], new=new, severity=f.get('severity')))
    for j, a in enumerate(v.get('digest_additions', [])):
        o = OV.get((k, 'digest_addition', j))
        if o and o.get('skip'): continue
        after, t = a.get('after', ''), a.get('text', '')
        if o: after, t = o.get('after', after), o.get('text', t)
        if after.strip() and d.count(after) == 1: d = d.replace(after, after + ' ' + t.strip())
        else: digbad.append(dict(package=k, kind='digest addition', index=j, why=f'anchor occurs {d.count(after) if after.strip() else 0} times', after=after[:200], text=t))
    for o in [o for (kk, kind, _), o in OV.items() if kk == k and kind == 'digest']:       # changes of the cross-check to the corrected digest
        if o.get('old', '').strip() and d.count(o['old']) == 1: d = d.replace(o['old'], o.get('new', ''))
        else: digbad.append(dict(package=k, kind='cross-check on a digest', why='old text not found once', old=o.get('old', '')[:200], new=o.get('new', '')))
    dig[k] = re.sub(r'\n{3,}', '\n\n', re.sub(r'[ \t]+\n', '\n', d)).strip()
late = json.load(open(V6 + '/late-texts.json', encoding='utf8')) if os.path.exists(V6 + '/late-texts.json') else {}
B8 = ['### 3.19 The later work, 24 December to 2 January', '', late.get('b8_intro', '').strip(), '']
B8 += ['**A. The question in four parts, and the join.**', '']
for k, title in THEMES:
    if k in dig and dig[k]: B8 += [f'*{title}.*', '', dig[k], '']
B8 += ['**B. The studies, family by family.**', '']
for k, title in FAMS:
    if k in dig and dig[k]: B8 += [f'*{title}.*', '', dig[k], '']
text['B8'] = re.sub(r'\n{3,}', '\n\n', '\n'.join(B8)).strip() + '\n'
# bearings, contradictions and gaps, with the checkers' corrections: input of the writer of the main page
gathered = {}
for k, (w, v) in packs.items():
    if k == 'MAIN': continue
    fb = [f for f in v.get('faults', []) if f.get('entry_kind') == 'bearing']
    bearing = fb[0]['new_text'] if fb and fb[0].get('new_text') else w.get('bearing_on_main_statement', '')
    FC, FG = faults(v, 'contradiction'), faults(v, 'gap'); con = []; gaps = []
    for i, c in enumerate(w.get('contradictions', [])):
        f = FC.get(i)
        if f and f.get('verdict') == 'drop': continue
        con.append(dict(c, checker_text=f.get('new_text')) if f and f.get('new_text') else c)
    for i, g in enumerate(w.get('gaps', [])):
        f = FG.get(i)
        if f and f.get('verdict') == 'drop': continue
        gaps.append(f['new_text'] if f and f.get('new_text') else g)
    gathered[k] = dict(bearing=bearing, bearing_verdict=v.get('bearing_verdict', ''), contradictions=con, gaps=gaps, checker_verdict=v.get('verdict', ''), not_done=w.get('not_done', ''))
os.makedirs(V6, exist_ok=True)
json.dump(gathered, open(V6 + '/gathered.json', 'w'), indent=1, ensure_ascii=False)
json.dump(dict(applied=applied, not_applied=notapplied, digest_changes_not_applied=digbad, waiting_for_a_checker=waiting), open(V6 + '/applied.json', 'w'), indent=1, ensure_ascii=False)
print('packages in:', list(packs), '| waiting for a checker:', waiting)
print('replacements applied', len(applied), dict(collections.Counter((a['package'], a['kind'][:4]) for a in applied)))
print('not applied', len(notapplied), dict(collections.Counter((a['package'], a['why'][:30]) for a in notapplied)))
print('digest changes that found no place:', len(digbad), [(d['package'], d['kind'], d.get('index')) for d in digbad])
print('step 3.19:', len(text['B8'].split()), 'words;', sum(1 for k in dig if dig[k]), 'digests')
if not dry:
    for p, t in text.items(): open(f'{W}/{p}.md', 'w', encoding='utf8').write(t)
