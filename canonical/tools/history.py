"""Validate the prior registers in memory. Publish only identifiers and evidence addresses."""
import csv, hashlib, io, json, re, sys, zipfile
from collections import Counter
from pathlib import Path
from intake import compressed, dump, git

out = Path(sys.argv[1])
ref = '5d2a91cfad732eaf28b0815e760abab67b05d850'
base = 'new/drive-obelisk-20261222-to-20270102/Obelisk-Theorem-Register-20261231-'
sources = []
rows = []
csv.field_size_limit(10_000_000)
for part in ['checkpoint1','supplement2']:
    path = base+part+'.zip'
    oid = git('rev-parse',ref+':'+path).decode().strip()
    data = git('cat-file','blob',oid)
    z = zipfile.ZipFile(io.BytesIO(data))
    root, = [n[:-10] for n in z.namelist() if n.count('/')==1 and n.endswith('SHA256SUMS')]
    checks = z.read(root+'SHA256SUMS').decode().splitlines()
    for line in checks:
        sha,name = line.split(None,1)
        if name.startswith('./'):
            name = root+name[2:]
        with z.open(name) as f:
            if hashlib.file_digest(f,'sha256').hexdigest()!=sha:
                raise SystemExit('Digest mismatch')
    info = dict(commit=ref,path=path,blob=oid,sha256=hashlib.sha256(data).hexdigest(),
                checked_members=len(checks),members=len(z.namelist()))
    sources.append(info)
    def table(name):
        return csv.DictReader(io.TextIOWrapper(z.open(root+name),encoding='utf-8-sig'))
    if part=='checkpoint1':
        counts = Counter()
        for row in table('statement-index.csv'):
            counts[row['kind']]+=1
            vals = [row[k] for k in ('id','commit','blob','line')]
            if not re.fullmatch(r'[a-f0-9]{64} [a-f0-9]{40} [a-f0-9]{40} [0-9]+',' '.join(vals)):
                raise SystemExit('Unrecognized historical locator')
            rows.append(tuple(vals))
        info['marker_types']=dict(counts)
        info['candidates']=sum(1 for r in table('headline-candidates.csv'))
    else:
        info['historic_routes']=sum(1 for r in table('historical-throughline-routing.csv'))
report=dict(sources=sources,rows=len(rows),sha256=compressed(out/'historical.tsv.gz',rows))
dump(out/'historical.json',report)
print(report)
