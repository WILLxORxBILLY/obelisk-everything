"""Source coverage for the joint audit (joint-audit-20270101/AUDIT.md). Own script, Python 3, read-only git queries.
Run from the repository root: python3 -I deep-pass-20261222/tools/joint_audit_sources_check.py
(1) every 40-hex commit the handoff names resolves to a commit object here;
(2) each of the twelve Codex releases the handoff pins is the same commit the night round read (PINNED-COMMITS.tsv), so the
    night readers' records, whose quotes the backfill quote check verifies, cover exactly these releases;
(3) the handoff's one-line description of each release: each key phrase is searched verbatim (with listed variants) in the
    release's folder, or, for eight releases whose studies are spread over the branch, in the branch's whole new/ tree (a hit
    there may come from another study), Markdown files first; a phrase not found is reported, not judged, a hit on a bare
    number is weak evidence only, and this part is reported, not part of the PASS;
(4) every SHA256SUMS file inside the pinned release folders: each listed file's bytes at that commit are hashed and
    compared (the releases' own replay bundles, checked byte for byte);
(5) the current peer heads: which cite the coherent-contact proofs' commit or the handoff, and whether any holds a shared
    proof ledger (a file with "ledger" in its name outside the collected folders)."""
import subprocess, re, hashlib, os, sys
def git(*a, check=True):
    r = subprocess.run(['git'] + list(a), capture_output=True)
    if check and r.returncode: return None
    return r.stdout
HANDOFF = ('20f037ea12ac5a8a34aeb5f2e763295319472c98', 'new/joint-acquisition-frontier/NEXT-JOINT-PRIMITIVE-CLOSURE-20261231.md')
text = git('show', '%s:%s' % HANDOFF).decode('utf8')
print('handoff %s:%s  sha256 %s  %d lines' % (HANDOFF[0][:12], HANDOFF[1], hashlib.sha256(text.encode('utf8')).hexdigest(), len(text.splitlines())))
ok = True
# (1)
shas = sorted(set(re.findall(r'\b[0-9a-f]{40}\b', text)))
bad = [s for s in shas if (git('cat-file', '-t', s) or b'').strip() != b'commit']
print('(1) commits named in the handoff: %d; resolve to commit objects here: %d; missing: %s' % (len(shas), len(shas) - len(bad), ', '.join(bad) or 'none'))
ok &= not bad
# (2) and (3)
LANES = [  # handoff label, commit, release folder(s), key phrases (each a list of verbatim variants)
 ('Chat casually in this fork', '2b239121e8c720454ac3caf33610ecc093173ab5', ['new/relational-origin'], [['tenth'], ['F22'], ['7→39→103→71→7', '7 -> 39 -> 103', '39, 103, 71']]),
 ('Review math and physics plugins', '270b4326dda250fc033ce445262355b032202381', ['new/observer-composition'], [['split-wire', 'split wire'], ['6,776', '6776'], ['Report 42', 'REPORT-42']]),
 ('obl research', '4c81047f170bcc0ee74dfa3381156a393cdfd3c2', ['new'], [['Seam.obl'], ['512-phase', '512 phase', '512']]),
 ('go ahead and boot up and familiarize with the obelisk work', '5bcfdd53d1f7b4521da4d7f73e17d8ff9bcbcbcc', ['new'], [['Blueprint 20'], ['PairFold'], ['rank-six', 'rank six']]),
 ('entropy', '501948c398fe9a21cdd55bf1f5a75d75e3af059a', ['new/entropy-geometric-frontier-20261228'], [['Report 37'], ['F09'], ['512']]),
 ('hidden return', '2dea1b93648c52dce8ec7322b332930272285d80', ['new'], [['348 physical points'], ['1,300 reachable pairs'], ['Report 19', 'REPORT-19']]),
 ('Check What to Pursue Next', '5bf2c2f29e0f30b9cc725363e4b3609330d2ecf5', ['new'], [['N+(M-1)d', 'N+(M−1)d', 'N+(M-1) d', '(M-1)d', '(M−1)d'], ['Report 20', 'Theorem 20.1']]),
 ('Review Codex Sessions', '906b027e0ab2a9d23849a20e2f9049f567698cbd', ['new'], [['13, 17 and 20'], ['4,608']]),
 ('Review Symmetry and Entropy Papers', '087f97e09f5e6d818fccd2baf853c656a5950077', ['new'], [['22-coordinate', '22 coordinates', '22-dimensional'], ['3-call', 'three calls', 'three-call'], ['6-call', 'six calls', 'six-call']]),
 ('Ground in Obelisk research', '560c721dd4dfafa05f01aecf28b5fd124dedafd0', ['new'], [['minimax'], ['opposite-bank', 'opposite bank']]),
 ('Papers', '977036eaad551b1e066db17b3b3c0fa0f81f4b78', ['new/correspondences'], [['dense'], ['moment threshold', 'moment']]),
 ('Explain current state and priorities', '11444cb06630c38c6c6591ee2e5edfff05edd375', ['new'], [['7/172'], ['1/8'], ['7/50']]),
]
pins = {}
for line in open('deep-pass-20261222/backfill-20261231/PINNED-COMMITS.tsv', encoding='utf8'):
    if line.startswith('#'): continue
    for s in re.findall(r'\b[0-9a-f]{40}\b', line): pins[s] = line.split('\t')[0]
same = [l for l in LANES if l[1] in pins]
print('(2) the twelve releases pinned in the handoff that are commits the night round read: %d of %d' % (len(same), len(LANES)))
ok &= len(same) == len(LANES)
print('(3) the handoff\'s key phrases, found verbatim in each release folder at its pinned commit:')
missing = 0
for label, c, folders, phrases in LANES:
    cells = []
    for variants in phrases:
        hit = None
        for v in variants:
            # prose first (Markdown), then any text file
            r = git('grep', '-n', '-F', '-I', '-m', '1', v, c, '--', *[':(glob)%s/**/*.md' % f for f in folders], check=False) or \
                git('grep', '-n', '-F', '-I', '-m', '1', v, c, '--', *folders, check=False)
            if r:
                first = r.decode('utf8', 'replace').splitlines()[0]
                path, ln = first.split(':', 3)[1:3]; hit = '%s (%s:%s)' % (v, path, ln); break
        cells.append(hit or 'NOT FOUND ' + ' / '.join(variants)); missing += hit is None
    print('    %s @%s' % (label, c[:9]))
    for x in cells: print('       ' + x[:170])
print('    phrases not found verbatim: %d (reported; the handoff may paraphrase)' % missing)
# (4)
print('(4) SHA256SUMS files inside the pinned release folders:')
tot_files = tot_bad = 0
for label, c, folders, _ in LANES + [('Correspondences 09', 'b09fba2571efaa3c7c5f9cdf3f22aeb63056a72b', ['new/correspondences/09'], []),
                                     ('coherent-contact proofs', '32e210f90bccaf2cfb0d2fa3cc487a9ff799f61c', ['new/joint-acquisition-frontier'], [])]:
    names = [n for n in git('ls-tree', '-r', '--name-only', c, '--', *folders).decode('utf8').splitlines() if os.path.basename(n) in ('SHA256SUMS', 'SHA256SUMS.txt', 'sha256sums.txt')]
    for n in names:
        d = os.path.dirname(n); good = bad = absent = 0
        for row in git('show', '%s:%s' % (c, n)).decode('utf8', 'replace').splitlines():
            m = re.match(r'([0-9a-f]{64})\s+\*?(.+)$', row.strip())
            if not m: continue
            p = os.path.normpath(os.path.join(d, m.group(2).strip())); b = git('show', '%s:%s' % (c, p))
            if b is None: b = git('show', '%s:%s' % (c, os.path.normpath(m.group(2).strip())))   # some manifests list paths from the repository root
            if b is None: absent += 1; continue
            if hashlib.sha256(b).hexdigest() == m.group(1): good += 1
            else: bad += 1
        tot_files += good + bad; tot_bad += bad
        print('    %-38s %s: %d match, %d differ, %d listed but not in the tree' % (label[:38], n, good, bad, absent))
print('    total: %d files hashed, %d differ' % (tot_files, tot_bad))
ok &= tot_bad == 0
# (5)
print('(5) current peer heads (refs fetched at run time):')
heads = git('for-each-ref', '--format=%(objectname) %(refname:short)', 'refs/remotes/origin/claude', 'refs/remotes/origin/research/joint-acquisition-frontier-20261231', 'refs/remotes/origin/research/correspondences-d92abba-9cb43c').decode().split('\n')
for h in filter(None, heads):
    sha, ref = h.split()
    cites = git('grep', '-l', '-E', '32e210f9|NEXT-JOINT-PRIMITIVE-CLOSURE', sha, check=False) or b''
    cites = [x.split(':', 1)[1] for x in cites.decode('utf8', 'replace').splitlines() if not re.match(r'^[^:]+:\d-|^[^:]+:20261222', x)]
    names = git('ls-tree', '-r', '--name-only', sha).decode('utf8', 'replace').splitlines()
    ledg = [n for n in names if re.search(r'ledger', os.path.basename(n), re.I) and not re.match(r'\d-|20261222', n)]
    date = git('log', '-1', '--format=%cI', sha).decode().strip()
    print('    %-45s %s %s  cites the proofs or handoff in %d file(s)%s; ledger-named files: %s' % (ref.replace('origin/', ''), sha[:9], date, len(cites),
          (' (e.g. ' + cites[0][:70] + ')') if cites else '', ', '.join(ledg[:3]) or 'none'))
print(('PASS' if ok else 'FAIL') + ' all handoff commits resolve, the twelve releases are the commits the night round read, and every release bundle file listed in a SHA256SUMS matches its bytes')
