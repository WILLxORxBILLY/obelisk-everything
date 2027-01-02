"""Is every member of the v10 complete reconstruction in this repo? usage: python3 -I v10_members_check.py SCRATCH RECEIPTS
SCRATCH holds scan/<top>/all.tsv (from rebuild_and_check.sh); RECEIPTS is V10-FULL-MEMBER-REBUILD-RECEIPTS.csv from Billy's
Drive (file id 1Xph7lrrIakJ_983ylOdxBDj9YLL68gbK, sha256 6b8c43cd6626e7fd208da0470652faa66fdee176f346e3dbd420aa00f4b1a868).
Compares every member's sha256 with every file and archive member in the repo, and re-hashes a sample on disk."""
import csv, sys, glob, random, hashlib, collections
csv.field_size_limit(10 ** 9)
S, R = sys.argv[1], sys.argv[2]
where = {}
for p in glob.glob(S + '/scan/*/all.tsv'):
    for r in csv.DictReader(open(p), delimiter='\t'): where.setdefault(r['sha256'], r['disk'])
expected = '6b8c43cd6626e7fd208da0470652faa66fdee176f346e3dbd420aa00f4b1a868'
got = hashlib.sha256(open(R, 'rb').read()).hexdigest()
print('receipts file sha256 matches the Drive file named in the docstring: %s' % (got == expected))
rows = list(csv.DictReader(open(R)))
miss = [r for r in rows if r['sha256'] not in where]
src = collections.Counter(r['source'] for r in rows)
random.seed(20261226)
sample = random.sample(rows, 300)
rehash = all(hashlib.sha256(open(where[r['sha256']], 'rb').read()).hexdigest() == r['sha256'] for r in sample if r['sha256'] in where)
print('members %d, distinct contents %d; by source %s' % (len(rows), len({r['sha256'] for r in rows}), dict(src)))
print('members whose content is not in the repo: %d' % len(miss))
print(('PASS' if not miss and rehash and got == expected else 'FAIL') + ' every v10 member content is in the repo; 300 sampled members re-hashed on disk match')
