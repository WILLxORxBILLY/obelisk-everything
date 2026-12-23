"""Apply the exact replacements that the agents returned (body reports, settled doubts) to the parts of version 4.
A replacement is applied only when its old text occurs exactly once in the part. Everything else is listed.
usage: python3 -I t_apply4.py [--dry]"""
import json, os, sys, shutil, collections
S = '/tmp/claude-0/s/359679107335/scratchpad'; V = S + '/bw/t/v4'
W = '/root/.claude/projects/-home-user-obelisk-everything/0fc4ba0e-0779-5cca-a716-d5c54c505705/subagents/workflows/'
dry = '--dry' in sys.argv
def results(wf):
    out = []
    p = W + wf + '/journal.jsonl'
    if not os.path.exists(p): return out
    for line in open(p, encoding='utf8'):
        try: r = json.loads(line)
        except Exception: continue
        if r.get('type') != 'result': continue
        v = r.get('result')
        if isinstance(v, str):
            try: v = json.loads(v)
            except Exception: continue
        if isinstance(v, dict): out.append(v)
    return out
bodies = [v for wf in ('wf_d20bcf52-3d0', 'wf_97b0e378-ad7') for v in results(wf) if 'group' in v]
doubts = [v for wf in ('wf_1e60c028-721', 'wf_ce66fbaf-90b') for v in results(wf) if 'part' in v and 'replacements' in v]
json.dump(bodies, open(V + '/bodies-applied.json', 'w', encoding='utf8'), ensure_ascii=False, indent=1)
json.dump(doubts, open(V + '/doubts-settled.json', 'w', encoding='utf8'), ensure_ascii=False, indent=1)
print('body groups:', sorted(v['group'] for v in bodies), '| doubt parts:', sorted(v['part'] for v in doubts))
os.makedirs(V + '/pre-apply', exist_ok=True)
PARTS = ['A1', 'A2a', 'A2b', 'A2c', 'B1', 'B2', 'B3', 'B4', 'C1', 'C2', 'C3', 'C4']
for p in PARTS:
    if not os.path.exists(f'{V}/pre-apply/{p}.md'): shutil.copyfile(f'{V}/{p}.md', f'{V}/pre-apply/{p}.md')
text = {p: open(f'{V}/pre-apply/{p}.md', encoding='utf8').read() for p in PARTS}
jobs = []
for v in bodies:
    for r in v['replacements']:
        if r['kind'] == 'correction': jobs.append((0, r['part'], r['old_text'], r['new_text'], 'body ' + r['body'] + ' correction'))
for v in doubts:
    for r in v['replacements']: jobs.append((1, v['part'], r['old_text'], r['new_text'], 'doubt ' + r.get('severity', '')))
for v in bodies:
    for r in v['replacements']:
        if r['kind'] == 'addition': jobs.append((2, r['part'], r['old_text'], r['new_text'], 'body ' + r['body'] + ' addition'))
jobs.sort(key=lambda j: j[0])
cnt = collections.Counter(); bad = []; applied = collections.defaultdict(list)
for _, part, old, new, tag in jobs:
    n = text[part].count(old) if old else 0
    if n == 1 and old != new: text[part] = text[part].replace(old, new, 1); cnt['applied ' + tag.split(' ')[0] + ' ' + tag.split(' ')[-1]] += 1; applied[part].append((old, new))
    else: bad.append((part, tag, n, old, new))
# second pass: an addition whose anchor sentence was changed by an earlier change goes after the changed anchor
still = []
for part, tag, n, old, new in bad:
    done = False
    if n == 0 and new.startswith(old) and len(new) > len(old):
        add = new[len(old):]
        cands = []
        for o2, n2 in applied[part]:
            if o2 == old or old in o2: cands.append(n2)
            elif o2 in old: cands.append(old.replace(o2, n2, 1))
        for c in cands:
            if text[part].count(c) == 1:
                text[part] = text[part].replace(c, c + add, 1); applied[part].append((c, c + add)); cnt['applied after a changed anchor'] += 1; done = True; break
    if not done: still.append((part, tag, n, old, new))
bad = still
# changes merged by hand, kept in a file so that a re-run applies them again
mp = V + '/manual-patches.json'
if os.path.exists(mp):
    done_keys = []
    for m in json.load(open(mp, encoding='utf8')):
        if text[m['part']].count(m['old_text']) == 1:
            text[m['part']] = text[m['part']].replace(m['old_text'], m['new_text'], 1); cnt['applied by hand'] += 1; done_keys.append(m.get('for', ''))
        else: print('  MANUAL PATCH DOES NOT MATCH:', m['part'], m['old_text'][:80])
    bad = [b for b in bad if not any(b[3][:60] in (m.get('covers') or '') for m in json.load(open(mp, encoding='utf8')))]
cnt['NOT applied'] = len(bad)
print(dict(cnt))
json.dump([dict(part=b[0], tag=b[1], matches=b[2], old_text=b[3], new_text=b[4]) for b in bad], open(V + '/not-applied.json', 'w', encoding='utf8'), ensure_ascii=False, indent=1)
for b in bad: print(f'  NOT APPLIED {b[0]} [{b[1]}] matches={b[2]} | OLD: {b[3][:90]!r}')
if not dry:
    for p in PARTS: open(f'{V}/{p}.md', 'w', encoding='utf8').write(text[p])
    print('parts written')
for p in PARTS: print(p, len(open(f'{V}/pre-apply/{p}.md', encoding='utf8').read().split()), '->', len(text[p].split()), 'words')
