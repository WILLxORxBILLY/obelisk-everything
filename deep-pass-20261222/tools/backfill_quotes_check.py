"""Check the quotes of the Dec 31 backfill fold-in (BACKFILL-20261231.md). Own code, Python 3; reads only.
Every reader record in backfill-20261231/readers/R*.jsonl has `claim` (an exact quote) and `source`:
"<ref>:<path>:<line>" for a file on a Codex branch of this repository (refs `origin/research/*`, `origin/codex/*`,
fetched by name; their commits are listed in BACKFILL-20261231.md), or "drive:<title>:<line>" for a file of Billy's
Drive folder (a copy under the folder given as the first argument, checked against the backfill manifest's SHA-256),
or "drive:<zip>/<member>:<line>" for a member of a Drive zip (read from the zip there, or, for the six session
archives over 10 MB, from the copies read on the MacBook, kept in a sibling folder `transcripts/<zip name>/` and listed
with their SHA-256 in backfill-20261231/MANIFEST-six-zips-from-macbook.tsv). A quote passes if, after joining white space, it occurs in the cited file within two lines of the cited
line; it passes "elsewhere" if it occurs in the file but not near that line (a cited range a-b counts as its lines). A quote that joins pieces with "..." (an omission) or " / "
(quoted lines of code, possibly with lines between them) passes if every piece occurs, in order, and the first one
near the cited line. Markdown emphasis and backquotes are ignored on both sides. Records whose source cannot be read (a ref not fetched, a Drive copy missing) are counted apart.
Branch files are read at the commits pinned in backfill-20261231/PINNED-COMMITS.tsv (fetch them by name or by commit;
rebuild_and_check.sh does). Usage: backfill_quotes_check.py [DRIVE_DIR] [IDS_FILE], or with the environment variable
BACKFILL_DRIVE_DIR; with IDS_FILE, only the record ids listed there (one per line)."""
import json, os, re, subprocess, sys, glob
here = os.path.dirname(os.path.abspath(__file__)); root = os.path.dirname(here); repo = os.path.dirname(root)
drive = sys.argv[1] if len(sys.argv) > 1 else os.environ.get('BACKFILL_DRIVE_DIR', '')
pins = {}
for l in open(os.path.join(root, 'backfill-20261231', 'PINNED-COMMITS.tsv'), encoding='utf8'):
    if l.strip() and not l.startswith('#'): b, c = l.split(); pins[b] = c
only = set(open(sys.argv[2]).read().split()) if len(sys.argv) > 2 else None
norm = lambda s: re.sub(r'\s+', ' ', re.sub(r'[*`_]', '', s)).strip()
cache = {}
def text(src):
    if src in cache: return cache[src]
    t = None
    if src.startswith('drive:'):
        name = src[6:]; p = os.path.join(drive, name)
        if drive and os.path.exists(p): t = open(p, encoding='utf8', errors='replace').read()
        elif drive and '.zip/' in name:
            z, member = name.split('.zip/', 1); zp = os.path.join(drive, z + '.zip')
            saved = os.path.join(os.path.dirname(drive.rstrip('/')), 'transcripts', z, member)
            if os.path.exists(zp):
                import zipfile
                try: t = zipfile.ZipFile(zp).read(member).decode('utf8', 'replace')
                except KeyError: t = None
            if t is None and os.path.exists(saved): t = open(saved, encoding='utf8', errors='replace').read()
    else:
        ref, path = src.split(':', 1)
        ref = pins.get(ref.replace('origin/', ''), ref)
        r = subprocess.run(['git', '-C', repo, 'show', '%s:%s' % (ref, path)], capture_output=True)
        if r.returncode == 0: t = r.stdout.decode('utf8', 'replace')
    cache[src] = t; return t
def split_source(s):
    m = re.match(r'^(drive:.+|[^:]+:.+):(\d+)(?:-(\d+))?$', s.strip())
    return (m.group(1), (int(m.group(2)), int(m.group(3) or m.group(2)))) if m else (s.strip(), None)
def find_in_order(pieces, hay):
    pos = 0; first = None
    for k in pieces:
        i = hay.find(k, pos)
        if i < 0: return None
        if first is None: first = i
        pos = i + len(k)
    return first
counts = {'near': 0, 'elsewhere': 0, 'not found': 0, 'unreadable': 0}; bad = []
for f in sorted(glob.glob(os.path.join(root, 'backfill-20261231', 'readers', 'R*.jsonl'))):
    for line in open(f, encoding='utf8'):
        line = line.strip()
        if not line: continue
        try: d = json.loads(line)
        except Exception: counts['unreadable'] += 1; bad.append(('unparsable line', f)); continue
        if only is not None and d.get('id') not in only: continue
        src, ln = split_source(str(d.get('source', '')))
        t = text(src)
        if t is None: counts['unreadable'] += 1; bad.append((d.get('id'), 'source not readable: ' + src)); continue
        q = norm(str(d.get('claim', '')).strip().strip('"').strip("'"))
        if not q: counts['not found'] += 1; bad.append((d.get('id'), 'empty claim')); continue
        lines = t.splitlines(); pieces = [x.strip() for x in re.split(r'\s*(?:\.\.\.|…)\s*|\s+/\s+', q) if x.strip()]
        whole = norm(t); at = find_in_order(pieces, whole)
        win = norm(' '.join(lines[max(0, ln[0] - 3): ln[1] + 2])) if ln else ''
        if at is not None and ln and pieces[0] in win: counts['near'] += 1
        elif at is not None: counts['elsewhere'] += 1
        else: counts['not found'] += 1; bad.append((d.get('id'), 'quote not found in ' + src))
print('quotes near the cited line: %(near)d; elsewhere in the file: %(elsewhere)d; not found: %(not found)d; source unreadable: %(unreadable)d' % counts)
for b in bad[:60]: print('   ', b[0], '|', b[1])
ok1 = counts['not found'] == 0 and counts['unreadable'] == 0
# part 2: every quoted string in BACKFILL-20261231.md occurs in a reader record it cites on that line, in any reader
# record, in the deep pass's own files, in CLAUDE.md, in the saved bundle guides or listing, or in the Drive copies.
claims = {}
for f in glob.glob(os.path.join(root, 'backfill-20261231', 'readers', 'R*.jsonl')):
    for line in open(f, encoding='utf8'):
        if line.strip():
            try: d = json.loads(line); claims[d['id']] = norm(str(d.get('claim', '')))
            except Exception: pass
pool = [norm(open(x, encoding='utf8', errors='replace').read()) for x in
        [os.path.join(root, n) for n in ('STATE.md', 'WRITE-UP.md', 'PREMISE-LEDGER.md', 'audit-20261228/FACTS2.md')] +
        glob.glob(os.path.join(root, 'open-questions', '*.md')) + [os.path.join(repo, 'CLAUDE.md'),
        os.path.join(root, 'backfill-20261231', 'bigzip-guides.txt'), os.path.join(root, 'backfill-20261231', 'dec11-archive-listing.txt')] +
        (glob.glob(os.path.join(drive, '*.md')) if drive else []) if os.path.exists(x)]
typed = {'Fold in the backfill', 'KEEP GOING FINISH ALL THE THINGS YOU WERE SETTING OUT TO ACHIEVE', 'Try the 5-mark proof', 'Force convergence next'}
n2 = 0; bad2 = []
for line in open(os.path.join(root, 'BACKFILL-20261231.md'), encoding='utf8'):
    ids = re.findall(r'\b(R\d-\d+)\b', line)
    for q in re.findall(r'"([^"]{12,})"', line):
        k = norm(q); n2 += 1
        if q in typed: continue
        if any(k in claims.get(i, '') for i in ids) or any(k in c for c in claims.values()) or any(k in s for s in pool): continue
        bad2.append(q[:90])
print('BACKFILL-20261231.md quotes checked: %d; not found in a source: %d' % (n2, len(bad2)))
for b in bad2: print('   ', b)
print(('PASS' if ok1 and not bad2 else 'FAIL') + ' every reader quote occurs in its cited file, and every quote in BACKFILL-20261231.md occurs in a checked record or source')
