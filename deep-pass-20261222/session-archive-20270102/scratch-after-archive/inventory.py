import os, hashlib, subprocess, re, sys, json
S = 'scratch'
REPO = '/home/user/obelisk-everything'
EXCL = set('rec scan lean03 lean-replay lean-replay2 lean-replay3 packs packs.before-repack packs.new dd pt q4z drive-new backfill transcripts exttxt pdftxt lit jsown jstxt notestxt peer pylibs drive-supp-0200 newyear afternoon-zip born_pdftxt gaptxt render mpall archive-build'.split())
EXT = {'.py', '.sh', '.jsonl', '.md', '.log', '.out', '.txt', '.tsv', '.csv', '.json', '.lean', '.js', '.err', '.time', ''}
PRIV = re.compile(rb'em_[A-Za-z0-9]{20,}|sk-[A-Za-z0-9]{20,}|gh[pousr]_[A-Za-z0-9]{20,}|AKIA[0-9A-Z]{16}|BEGIN [A-Z ]*PRIVATE KEY|xox[bp]-|"role": ?"user"')
USERISH = re.compile(r'user|message|transcript|turns', re.I)
cands = []
for root, dirs, files in os.walk(S):
    rel = os.path.relpath(root, S)
    top = rel.split(os.sep)[0]
    if top in EXCL: dirs[:] = []; continue
    dirs[:] = [d for d in dirs if d not in ('__pycache__', 'pylib', 'site-packages', 'node_modules', '.lake')]
    for f in files:
        p = os.path.join(root, f); r = os.path.relpath(p, S)
        if os.path.islink(p): continue
        ext = os.path.splitext(f)[1].lower()
        if ext not in EXT: continue
        sz = os.path.getsize(p)
        if sz == 0 or sz > 1_000_000: continue
        cands.append((r, p, sz))
# git blob ids
ids = []
for r, p, sz in cands:
    b = open(p, 'rb').read()
    ids.append(hashlib.sha1(b'blob %d\0' % len(b) + b).hexdigest())
chk = subprocess.run(['git', '-C', REPO, 'cat-file', '--batch-check'], input='\n'.join(ids) + '\n', capture_output=True, text=True).stdout.splitlines()
missing = [(c, i) for c, i, line in zip(cands, ids, chk) if line.endswith('missing')]
keep, priv, userish = [], [], []
for (r, p, sz), i in missing:
    b = open(p, 'rb').read()
    if PRIV.search(b): priv.append(r); continue
    if USERISH.search(os.path.basename(r)) and not r.endswith('.py'): userish.append(r); continue
    keep.append((r, sz))
print('candidates', len(cands), '| already in git objects', len(cands) - len(missing), '| not in git', len(missing))
print('excluded for private patterns', len(priv), '| excluded by user/message/transcript names', len(userish))
print('to archive', len(keep), 'files,', round(sum(s for _, s in keep) / 1e6, 1), 'MB')
json.dump({'keep': keep, 'priv': priv, 'userish': userish}, open(S + '/archive-build/plan.json', 'w'))
from collections import Counter
print(Counter(r.split('/')[0] if '/' in r else '(top)' for r, _ in keep).most_common(25))
print('private-pattern files (first 15):', priv[:15])
