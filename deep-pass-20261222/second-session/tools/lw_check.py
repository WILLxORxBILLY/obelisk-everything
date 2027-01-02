#!/usr/bin/env python3
"""Check every reader record of the later-work fold-in (24 Dec 2026 to 2 Jan 2027).
A record passes as 'exact' when its claim stands word for word (white space collapsed) in the named
file at the named commit. Records that need an omission mark, and records of Drive-only sources, are
kept apart and do not go into the evidence index.
usage: python3 -I lw_check.py SCRATCH REPO   -> SCRATCH/lw/records.json, SCRATCH/lw/files/<commit>/<path>"""
import json, re, subprocess, sys, glob, os, collections
S = sys.argv[1]; REPO = sys.argv[2]
B = S + '/lw/rec/deep-pass-20261222'
OTHER = 'd041ebec3b69bb4701e080f85854647e82668c59'          # the other deep-pass branch, where the records are
pins = collections.defaultdict(list)
for ln in open(B + '/backfill-20261231/PINNED-COMMITS.tsv', encoding='utf8'):
    if ln.startswith('#') or '\t' not in ln: continue
    b, c = ln.rstrip('\n').split('\t')[:2]
    pins[b.split(':', 1)[-1]].append(c.strip())
cache = {}
def full(c):
    p = subprocess.run(['git', '-C', REPO, 'rev-parse', '--verify', '-q', c + '^{commit}'], capture_output=True, text=True)
    return p.stdout.strip() or None
def show(commit, path):
    k = (commit, path)
    if k not in cache:
        p = subprocess.run(['git', '-C', REPO, 'show', f'{commit}:{path}'], capture_output=True)
        cache[k] = p.stdout if p.returncode == 0 else None
    return cache[k]
norm = lambda s: re.sub(r'\s+', ' ', s).strip()
def test(text, claim):
    nt = norm(text)
    for cl in (claim, claim.replace(' / ', ' ')):
        if norm(cl) in nt: return 'exact'
    parts = [norm(p) for p in re.split(r'\s*(?:\.\.\.|…|\[\.\.\.\])\s*', claim) if norm(p)]
    pos = 0
    for p in parts:
        i = nt.find(p, pos)
        if i < 0: return 'not found'
        pos = i + len(p)
    return 'exact with omission'
out = {}; st = collections.Counter(); bad = []
for f in sorted(glob.glob(B + '/backfill-20261231/readers/*.jsonl')):
    for ln in open(f, encoding='utf8'):
        if not ln.strip(): continue
        r = json.loads(ln); src = r.get('source', ''); res = 'unparsed'; got = None
        if src.startswith('drive:'): res = 'drive source, not checked here'
        else:
            m = re.match(r'^(.+?):(.+?):(\d+)(?:-\d+)?$', src)
            if m:
                head, path, line = m.group(1), m.group(2), int(m.group(3))
                branch = head[7:] if head.startswith('origin/') else None
                cands = []
                if r.get('commit'): cands.append(r['commit'])
                if re.fullmatch(r'[0-9a-f]{7,40}', head): cands.append(head)
                if head == 'HEAD': cands.append(OTHER)
                if branch: cands += pins.get(branch, []) + ['origin/' + branch]
                res = 'no file at commit'
                for c in cands:
                    c = full(c)
                    if not c: continue
                    t = show(c, path)
                    if t is None: continue
                    v = test(t.decode('utf8', 'replace'), r.get('claim', ''))
                    if v == 'exact' or (v == 'exact with omission' and res != 'exact'):
                        res = v; got = (c, path, line, branch)
                        if v == 'exact': break
                    elif res == 'no file at commit': res = 'not found'
        st[res] += 1
        r['_check'] = res
        if got: r['_commit'], r['_path'], r['_line'], r['_branch'] = got
        out[r['id']] = r
        if res not in ('exact', 'exact with omission', 'drive source, not checked here'): bad.append((r['id'], res, src[:100]))
json.dump(out, open(S + '/lw/records.json', 'w'), ensure_ascii=False)
n = 0
for r in out.values():
    if r['_check'] == 'exact':
        p = f"{S}/lw/files/{r['_commit']}/{r['_path']}"
        if not os.path.exists(p):
            os.makedirs(os.path.dirname(p), exist_ok=True); open(p, 'wb').write(show(r['_commit'], r['_path'])); n += 1
print('records', len(out), dict(st), '| files written', n)
for b in bad[:12]: print('  ', b)
