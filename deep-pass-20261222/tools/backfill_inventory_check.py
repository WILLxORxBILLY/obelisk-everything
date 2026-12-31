"""The Dec 31 backfill: what arrived and what is already in the collection (BACKFILL-20261231.md, section 1).
Own code, Python 3; reads only. Inputs, all in backfill-20261231/:
- drive-inventory.tsv: every file of Billy's Drive folder "obelisk" created on 2026-12-31 (Drive listing), with the
  local copy's size and SHA-256 for the files up to 10 MB (the connector's limit);
- Obelisk-Drive-backfill-20261231-manifest.csv: the backfill's own manifest (199 rows: name, bytes, SHA-256);
- bigzip-member-hashes.tsv: the first 10 hex digits of the SHA-256 of every member of the 15 recovery bundles over
  10 MB, computed read-only on the MacBook's Drive copy;
- bigzip-new-member-names.tsv, dec11-archive-listing.txt: names of the members not found in the collection.
Checks: (1) the counts of the listing and the downloads; (2) every manifest row against the Drive listing (title and
bytes) and, where downloaded, the local SHA-256; (3) with SCAN_DIR (the collection's SHA-256 index of every file,
zip members included, `<top>/all.tsv`, as built for recovery_crosswalk_check.py, for this branch's top folders 1 to 7)
and this branch's deep-pass-20261222, inventory-20261222 and new folders (hashed here), how many big-bundle members
are already in the collection, by 10-digit prefix; (4) how many of the members not found are files of the Codex
base commit d92abba42 (codex/consolidated-20261228) in its seven folders that this branch lacks, hashed from git
(files only, not members of zips there).
Usage: backfill_inventory_check.py [SCAN_DIR], or with the environment variable BACKFILL_SCAN_DIR"""
import csv, glob, hashlib, os, sys, collections
here = os.path.dirname(os.path.abspath(__file__)); root = os.path.dirname(here); repo = os.path.dirname(root)
B = os.path.join(root, 'backfill-20261231'); ok = True
inv = list(csv.DictReader(open(os.path.join(B, 'drive-inventory.tsv'), newline='', encoding='utf8'), delimiter='\t'))
man = list(csv.DictReader(open(os.path.join(B, 'Obelisk-Drive-backfill-20261231-manifest.csv'), newline='', encoding='utf8')))
key = lambda r, *names: next((r[n] for n in names if n in r and r[n] not in (None, '')), '')
down = [r for r in inv if key(r, 'downloaded').lower() == 'yes']
big = [r for r in inv if int(key(r, 'bytes') or 0) > 10_000_000]
print('(1) Drive files created on 2026-12-31 in the folder: %d; up to 10 MB and copied here: %d; over 10 MB: %d' % (len(inv), len(down), len(big)))
ok &= len(inv) == 203 and len(down) == 182 and len(big) == 21
by_title = {key(r, 'title'): r for r in inv}
found = size_ok = sha_ok = sha_checked = 0
for m in man:
    r = by_title.get(m['filename'])
    if not r: continue
    found += 1; size_ok += int(key(r, 'bytes') or -1) == int(m['bytes'])
    if key(r, 'downloaded').lower() == 'yes' and key(r, 'sha256'):
        sha_checked += 1; sha_ok += key(r, 'sha256') == m['sha256']
print('(2) manifest rows %d: titles on the Drive %d, sizes agree %d, SHA-256 checked %d and agree %d' % (len(man), found, size_ok, sha_checked, sha_ok))
ok &= len(man) == 199 and found == 199 and size_ok == 199 and sha_checked == sha_ok == 179
rows = [l.rstrip('\n').split('\t') for l in open(os.path.join(B, 'bigzip-member-hashes.tsv'), encoding='utf8') if not l.startswith('#')]
per = collections.Counter(r[1] for r in rows)
print('(3) members of the 15 recovery bundles over 10 MB hashed: %d (%s)' % (len(rows), ', '.join('%s %d' % (z[6:40], n) for z, n in per.items())))
ok &= len(rows) == 11711
scan = sys.argv[1] if len(sys.argv) > 1 else os.environ.get('BACKFILL_SCAN_DIR', '')
if scan and glob.glob(os.path.join(scan, '*', 'all.tsv')):
    idx = set()
    for p in glob.glob(os.path.join(scan, '*', 'all.tsv')):
        with open(p, newline='', encoding='utf8', errors='replace') as f:
            for r in csv.DictReader(f, delimiter='\t'):
                if r.get('sha256'): idx.add(r['sha256'][:10])
    for top in ('deep-pass-20261222', 'inventory-20261222', 'new'):
        for dp, dn, fn in os.walk(os.path.join(repo, top)):
            for x in fn:
                try: idx.add(hashlib.sha256(open(os.path.join(dp, x), 'rb').read()).hexdigest()[:10])
                except OSError: pass
    new = collections.Counter(r[1] for r in rows if r[2] not in idx)
    print('    already in the collection: %d; not found: %d' % (len(rows) - sum(new.values()), sum(new.values())))
    for z, n in sorted(new.items(), key=lambda x: -x[1]): print('      %-70s %4d not found (of %d)' % (z, n, per[z]))
    names = [l.split('\t') for l in open(os.path.join(B, 'bigzip-new-member-names.tsv'), encoding='utf8')]
    print('    names recorded for the members not found: %d' % len(names))
    ok &= sum(new.values()) == 407 and len(names) == 407
    import subprocess
    base, tops = 'd92abba426b55635cc47e15e88d22c280556e9bf', ['framework-20261223', 'obl-20261223', 'algorithm-20261223', 'beal-pickup-20261223', 'provenance', 'branch-variants', 'recovery-20261228']
    ls = subprocess.run(['git', '-C', repo, 'ls-tree', '-r', base, '--'] + tops, capture_output=True, text=True)
    blobs = sorted({l.split()[2] for l in ls.stdout.splitlines() if l.split()[1] == 'blob'})
    if ls.returncode == 0 and blobs:
        cat = subprocess.run(['git', '-C', repo, 'cat-file', '--batch'], input=('\n'.join(blobs) + '\n').encode(), capture_output=True).stdout
        bidx, pos = set(), 0
        while pos < len(cat):
            nl = cat.index(b'\n', pos); size = int(cat[pos:nl].split()[2]); body = cat[nl + 1: nl + 1 + size]
            bidx.add(hashlib.sha256(body).hexdigest()[:10]); pos = nl + 1 + size + 1
        inbase = sum(1 for r in rows if r[2] not in idx and r[2] in bidx)
        print('(4) of the %d not found, files of the Codex base d92abba42 in its seven folders this branch lacks (%d distinct files hashed): %d' % (sum(new.values()), len(blobs), inbase))
        ok &= len(blobs) == 4108 and inbase == 93
    else:
        print('(4) the Codex base commit d92abba42 is not in this clone: skipped')
else:
    print('    (no SCAN_DIR given: the collection comparison is skipped)')
print(('PASS' if ok else 'FAIL') + ' the backfill inventory: 203 files, 182 copied (the 179 the manifest lists match its SHA-256), 21 over 10 MB; 11,711 big-bundle members hashed, 407 of them not in the collection, 93 of those in the Codex base')
