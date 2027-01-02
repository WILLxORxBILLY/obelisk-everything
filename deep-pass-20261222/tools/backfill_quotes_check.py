"""Check the quotes of the Dec 31 backfill fold-in (BACKFILL-20261231.md). Own code, Python 3; reads only.

Part 1. Every record in backfill-20261231/readers/R*.jsonl (readers R1 to R19) and M.jsonl (records the main session
took by script) has `claim` (an exact quote) and `source`:
  "<ref>:<path>:<line>"  a file on a branch of this repository, read at the commit pinned for that branch in
                         backfill-20261231/PINNED-COMMITS.tsv ("HEAD" for a collected file, which never changes);
  "drive:<title>:<line>" a file of Billy's Drive folder, read from DRIVE_DIR;
  "<ref>:<file>.pdf:p.<page> (pdftotext -layout line <line>)"  one page of a PDF, read with pdftotext -layout
                         (poppler-utils; the layout line numbers depend on its version, were taken with
                         pdftotext 24.02.0, and the log prints the version used; without pdftotext these
                         records count as unreadable);
  "drive:<zip>/<member>:<line>"  a member of a Drive zip, read from the zip in DRIVE_DIR or, for the six session
                         archives over 10 MB, from the copies read on the MacBook, kept in the sibling folder
                         `transcripts/<zip name>/`.
Before a Drive file is used its SHA-256 is compared with the backfill manifest's or, for the evening files, with
backfill-20261231/EVENING-DRIVE-FILES.tsv (a zip member: its zip's), and a
MacBook copy's with backfill-20261231/MANIFEST-*-from-macbook.tsv; a difference fails the check.
Text is compared after removing * ` _, writing every quotation mark and apostrophe as ", and joining white space. A quote may join pieces with "..." or "…" (an
omission) or " / " (lines of code, possibly with lines between); the pieces must occur in order, each starting at
most 300 characters after the end of the one before (at most 1,000 for the records listed, with what their longer
omission leaves out, in backfill-20261231/LONG-OMISSIONS-REVIEWED.tsv). A quote counts as "near" if its first piece starts within two
lines of the cited line (a range a-b counts as its lines), "elsewhere" if only farther away. Every omitted stretch is
printed at the end of the log, for review.

Part 2. Every quoted string of 12 or more characters in BACKFILL-20261231.md (quotation marks paired in order on each line) must occur in a record cited on the same
line (R<n>-<k> or M-<k>). A quote found only in records the line does not cite fails. A quote in no record may occur
in the deep pass's own files, CLAUDE.md or the saved bundle guides or listing, or, on a line that cites no record, in
the Drive notes; those are listed in the log. Five requests Billy typed in this conversation, and the short reviewed
exception list below, are listed as such.

Usage: backfill_quotes_check.py [DRIVE_DIR] [IDS_FILE], or with the environment variable BACKFILL_DRIVE_DIR;
with IDS_FILE, only the record ids listed there (one per line). Fetch the pinned commits first
(rebuild_and_check.sh does)."""
import csv, glob, hashlib, json, os, re, subprocess, sys
here = os.path.dirname(os.path.abspath(__file__)); root = os.path.dirname(here); repo = os.path.dirname(root)
B = os.path.join(root, 'backfill-20261231')
drive = sys.argv[1] if len(sys.argv) > 1 else os.environ.get('BACKFILL_DRIVE_DIR', '')
only = set(open(sys.argv[2]).read().split()) if len(sys.argv) > 2 else None
MAXGAP = 300
longok = {l.split('\t')[0] for l in open(os.path.join(B, 'LONG-OMISSIONS-REVIEWED.tsv'), encoding='utf8') if l.strip() and not l.startswith('#')}
pins = {}
for l in open(os.path.join(B, 'PINNED-COMMITS.tsv'), encoding='utf8'):
    if l.strip() and not l.startswith('#'): b, c = l.split(); pins[b] = c
man = {r['filename']: r['sha256'] for r in csv.DictReader(open(os.path.join(B, 'Obelisk-Drive-backfill-20261231-manifest.csv'), encoding='utf8')) if r['sha256']}
man.update({r['filename']: r['sha256'] for r in csv.DictReader(open(os.path.join(B, 'EVENING-DRIVE-FILES.tsv'), encoding='utf8'), delimiter='\t') if len(r['sha256']) == 64})
mac = {}
for mf in sorted(glob.glob(os.path.join(B, 'MANIFEST-*-from-macbook.tsv'))):
    for l in open(mf, encoding='utf8'):
        if l.strip() and not l.startswith('#'): m, _, s = l.rstrip('\n').split('\t'); mac[m] = s
norm = lambda s: re.sub(r'\s+', ' ', re.sub(r'[*`_]', '', re.sub('[\u2018\u2019\u201c\u201d\']', '"', s))).strip()
sha = lambda p: hashlib.sha256(open(p, 'rb').read()).hexdigest()
hashes = {'manifest equal': set(), 'not in the manifest': set(), 'MacBook copy equal': set(), 'different': set()}
def checked(p, key, table, ok_label):
    if p in hashes[ok_label] or p in hashes['not in the manifest']: return True
    if key not in table: hashes['not in the manifest'].add(p); return True
    if sha(p) == table[key]: hashes[ok_label].add(p); return True
    hashes['different'].add(p); return False
cache = {}
def text(src):
    if src in cache: return cache[src]
    t = None
    if src.startswith('drive:'):
        name = src[6:]; p = os.path.join(drive, name)
        if drive and os.path.isfile(p):
            if checked(p, name, man, 'manifest equal'): t = open(p, encoding='utf8', errors='replace').read()
        elif drive and '.zip/' in name:
            z, member = name.split('.zip/', 1); zp = os.path.join(drive, z + '.zip')
            saved = os.path.join(os.path.dirname(drive.rstrip('/')), 'transcripts', z, member)
            if os.path.isfile(zp):
                if checked(zp, z + '.zip', man, 'manifest equal'):
                    import zipfile
                    try: t = zipfile.ZipFile(zp).read(member).decode('utf8', 'replace')
                    except KeyError: t = None
            elif os.path.isfile(saved):
                if checked(saved, z + '/' + member, mac, 'MacBook copy equal'): t = open(saved, encoding='utf8', errors='replace').read()
    else:
        ref, path = src.split(':', 1)
        ref = pins.get(ref.replace('origin/', ''), ref)
        r = subprocess.run(['git', '-C', repo, 'show', '%s:%s' % (ref, path)], capture_output=True)
        if r.returncode == 0: t = r.stdout.decode('utf8', 'replace')
    cache[src] = t; return t
def pdf_page(src, page):
    """one page of a PDF on a branch or in the collection, as `pdftotext -layout` gives it (None if pdftotext is missing)"""
    import shutil, tempfile
    if not shutil.which('pdftotext'): return None
    ref, path = src.split(':', 1); ref = pins.get(ref.replace('origin/', ''), ref)
    r = subprocess.run(['git', '-C', repo, 'show', '%s:%s' % (ref, path)], capture_output=True)
    if r.returncode: return None
    with tempfile.TemporaryDirectory() as d:
        f = os.path.join(d, 'x.pdf'); open(f, 'wb').write(r.stdout)
        o = subprocess.run(['pdftotext', '-layout', '-f', str(page), '-l', str(page), f, '-'], capture_output=True)
    return o.stdout.decode('utf8', 'replace') if o.returncode == 0 else None
def pdf_version():
    """the pdftotext in use, as its -v line reports it (None if pdftotext is missing)"""
    import shutil
    if not shutil.which('pdftotext'): return None
    r = subprocess.run(['pdftotext', '-v'], capture_output=True); out = (r.stderr + r.stdout).decode('utf8', 'replace')
    m = re.search(r'pdftotext version (\S+)', out)
    return ('pdftotext %s%s' % (m.group(1), ' (poppler)' if 'oppler' in out else '')) if m else 'pdftotext (no version reported)'
def split_source(s):
    m = re.match(r'^(.+\.pdf):p\.(\d+) \(pdftotext -layout line (\d+)\)$', s.strip())
    if m:
        k = 'pdf|%s|%s' % (m.group(1), m.group(2))
        if k not in cache: cache[k] = pdf_page(m.group(1), int(m.group(2)))
        return k, (int(m.group(3)), int(m.group(3)))
    m = re.match(r'^(drive:.+|[^:]+:.+):(\d+)(?:-(\d+))?$', s.strip())
    return (m.group(1), (int(m.group(2)), int(m.group(3) or m.group(2)))) if m else (s.strip(), None)
def chain_from(pieces, hay, i0, gap):
    """Spans of all pieces with piece 0 at i0 and each later piece starting at most `gap` after the one before."""
    def rest(k, pos, acc):
        if k == len(pieces): return acc
        i = hay.find(pieces[k], pos)
        while 0 <= i <= pos + gap:
            r = rest(k + 1, i + len(pieces[k]), acc + [(i, i + len(pieces[k]))])
            if r: return r
            i = hay.find(pieces[k], i + 1)
        return None
    return rest(1, i0 + len(pieces[0]), [(i0, i0 + len(pieces[0]))])
def chains(pieces, hay, gap):
    i = hay.find(pieces[0])
    while i >= 0:
        c = chain_from(pieces, hay, i, gap)
        if c: yield c
        i = hay.find(pieces[0], i + 1)
files = sorted(glob.glob(os.path.join(B, 'readers', 'R*.jsonl'))) + [os.path.join(B, 'readers', 'M.jsonl')]
counts = {'near': 0, 'elsewhere': 0, 'not found': 0, 'unreadable': 0}; bad = []; omitted = []; npdf = 0
claims = {}
for f in files:
    for line in open(f, encoding='utf8'):
        line = line.strip()
        if not line: continue
        try: d = json.loads(line)
        except Exception: counts['unreadable'] += 1; bad.append(('unparsable line', f)); continue
        claims[d.get('id')] = norm(str(d.get('claim', '')))
        if only is not None and d.get('id') not in only: continue
        src, ln = split_source(str(d.get('source', '')))
        npdf += src.startswith('pdf|')
        t = text(src)
        if t is None: counts['unreadable'] += 1; bad.append((d.get('id'), 'source not readable or its checksum differs: ' + src)); continue
        q = norm(str(d.get('claim', '')).strip().strip('"').strip("'"))
        if not q: counts['not found'] += 1; bad.append((d.get('id'), 'empty claim')); continue
        lines = t.splitlines(); whole = norm(t)
        pieces = [x.strip() for x in re.split(r'\s*(?:\.\.\.|…)\s*|\s+/\s+', q) if x.strip()]
        found = list(chains(pieces, whole, 1000 if d.get('id') in longok else MAXGAP))
        near = None
        if ln:
            a, b = max(0, ln[0] - 3), ln[1] + 2
            win = norm(' '.join(lines[a:b])); pre = len(norm('\n'.join(lines[:a])))
            ws = whole.find(win, max(0, pre - 50)) if win else -1
            if ws < 0 and win: ws = whole.find(win)
            near = next((c for c in found if ws >= 0 and ws <= c[0][0] < ws + len(win)), None)
        use = near or (found[0] if found else None)
        if near: counts['near'] += 1
        elif found: counts['elsewhere'] += 1; bad.append((d.get('id'), 'found farther than two lines from the cited line'))
        else: counts['not found'] += 1; bad.append((d.get('id'), 'quote not found (pieces in order, gaps at most %d characters) in %s' % (MAXGAP, src)))
        if use and len(use) > 1:
            omitted.append((d.get('id'), [whole[use[k][1]:use[k + 1][0]].strip() for k in range(len(use) - 1)]))
print('records: %d; quotes near the cited line: %d; elsewhere in the file: %d; not found: %d; source unreadable: %d'
      % (sum(counts.values()), counts['near'], counts['elsewhere'], counts['not found'], counts['unreadable']))
print('Drive and MacBook copies used: %d equal to the backfill manifest or EVENING-DRIVE-FILES.tsv, %d equal to the MacBook manifests, %d not listed in a manifest, %d different'
      % (len(hashes['manifest equal']), len(hashes['MacBook copy equal']), len(hashes['not in the manifest']), len(hashes['different'])))
for p in sorted(hashes['not in the manifest']): print('    not listed:', os.path.basename(p))
pv = pdf_version()
print(('PDF pages read with %s, for %d records (their layout line numbers were taken with pdftotext 24.02.0)' % (pv, npdf)) if pv else
      'PDF pages: pdftotext not found, so the %d records that cite a PDF page count as unreadable' % npdf)
for b in bad[:80]: print('   ', b[0], '|', b[1])
ok1 = counts['not found'] == 0 and counts['unreadable'] == 0 and not hashes['different']
pool_own = [norm(open(x, encoding='utf8', errors='replace').read()) for x in
        [os.path.join(root, n) for n in ('STATE.md', 'WRITE-UP.md', 'PREMISE-LEDGER.md', 'audit-20261228/FACTS2.md')] +
        sorted(glob.glob(os.path.join(root, 'open-questions', '*.md'))) + [os.path.join(repo, 'CLAUDE.md'),
        os.path.join(B, 'bigzip-guides.txt'), os.path.join(B, 'dec11-archive-listing.txt')] if os.path.exists(x)]
pool_drive = [norm(open(x, encoding='utf8', errors='replace').read()) for x in (sorted(glob.glob(os.path.join(drive, '*.md'))) if drive else [])]
exceptions = {'there are no adopted laws': "Billy's words of Dec 28, kept in STATE.md; a Codex audit quotes them too (R11-15)",
              'selection reads the present state': "STATE.md's own words (the P1 line); a pick-up file quotes them too (R15-06)"}
typed = {'Fold in the backfill', 'KEEP GOING FINISH ALL THE THINGS YOU WERE SETTING OUT TO ACHIEVE', 'Try the 5-mark proof', 'Force convergence next', 'Fold in new commits'}
n2 = {'in a cited record': 0, 'recorded by the main session as typed by Billy in this conversation (not checkable from the repository)': 0, 'in the reviewed exception list': 0, 'in no record; in the deep pass, CLAUDE.md or the saved listings': 0, 'in no record; in a Drive note, on a line citing no record': 0}
listed = []; bad2 = []
for no, line in enumerate(open(os.path.join(root, 'BACKFILL-20261231.md'), encoding='utf8'), 1):
    ids = re.findall(r'\b(R\d+-\d+|M-\d+)\b', line)
    for q in [s for s in line.split('"')[1::2] if len(s) >= 12]:
        k = norm(q)
        if q in typed: n2['recorded by the main session as typed by Billy in this conversation (not checkable from the repository)'] += 1; listed.append((no, 'typed', q)); continue
        if any(k in claims.get(i, '') for i in ids): n2['in a cited record'] += 1; continue
        if q in exceptions: n2['in the reviewed exception list'] += 1; listed.append((no, 'exception: ' + exceptions[q], q)); continue
        holders = sorted(i for i, c in claims.items() if k in c)
        if holders: bad2.append('l.%d %s | occurs only in uncited record(s) %s' % (no, q[:70], ', '.join(holders[:4]))); continue
        if any(k in s for s in pool_own):
            n2['in no record; in the deep pass, CLAUDE.md or the saved listings'] += 1; listed.append((no, 'deep pass', q)); continue
        if any(k in s for s in pool_drive):
            if ids: bad2.append('l.%d %s | only in a Drive note, on a line that cites study records' % (no, q[:70])); continue
            n2['in no record; in a Drive note, on a line citing no record'] += 1; listed.append((no, 'Drive note', q)); continue
        bad2.append('l.%d %s | not found in a record or source' % (no, q[:70]))
print('BACKFILL-20261231.md quotes: %d; ' % (sum(n2.values()) + len(bad2)) + '; '.join('%s: %d' % kv for kv in n2.items()) + '; failing: %d' % len(bad2))
for b in bad2: print('   ', b)
print(('PASS' if ok1 and not bad2 else 'FAIL') + ' every record quote occurs at its cited line in a checksum-verified source, and every quote in BACKFILL-20261231.md occurs in a record it cites, in a listed source if it occurs in no record, or in the reviewed exception list')
print('\nQuotes of BACKFILL-20261231.md matched outside the records (line, kind, quote):')
for no, kind, q in listed: print('  l.%d | %s | %s' % (no, kind, q[:110]))
print('\nOmitted stretches, for review (record id: the text each "..." or " / " leaves out):')
for i, gaps in omitted:
    for g in gaps: print('  %s | %s' % (i, g if g else '(nothing: adjacent pieces)'))
