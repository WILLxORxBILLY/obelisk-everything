"""Prepare an isolated registry candidate and a private review queue without promotion."""
import gzip, json, os, shutil, subprocess as sp, sys
from pathlib import Path
from intake import git, ROOT, PINS, dump

tools = Path(__file__).resolve().parent
stage = Path(sys.argv[1]).resolve()
if stage.is_relative_to(ROOT) and not stage.is_relative_to(ROOT/'.git'):
    sys.exit('Place the staging directory outside the worktree')
stage.mkdir(mode=0o700,parents=True,exist_ok=False)
out=stage/'registry'
def run(name,*args):
    sp.run([sys.executable,'-B',tools/name,out,*args],cwd=ROOT,check=True)
run('intake.py','--custody')
(out/'review.json').rename(stage/'review.json')
for name in ('sources.json','lanes.json','historical.json','historical.tsv.gz','claims.psv','recovery.json'):
    shutil.copyfile(PINS/name,out/name)
snapshot=json.loads((out/'manifest.json').read_text())
review=json.loads((stage/'review.json').read_text())
private=Path(git('rev-parse','--absolute-git-dir').decode().strip())/'obelisk-custody'/snapshot['cutoff_utc']
oids=set()
with gzip.open(private/'custody.tsv.gz','rt') as f:
    for row in f:
        oid,mask,mode,name=row.split('\t')
        if mode.startswith('100') and json.loads(name).lower().endswith(('.md','.lean','.obl','.py','.rs')):
            oids.add(oid)
check=git('--no-lazy-fetch','cat-file','--batch-check',data=('\n'.join(sorted(oids))+'\n').encode())
need=[row.split()[0] for row in check.splitlines() if row.endswith(b'missing')]
for i in range(0,len(need),500):
    git('-c','fetch.negotiationAlgorithm=noop','fetch','--quiet','--no-tags','--no-write-fetch-head','--refmap=','--stdin','origin',
        data=b'\n'.join(need[i:i+500])+b'\n')
run('census.py')
run('catalog.py')
run('catalog.py','--check')
def blobs(directory):
    with gzip.open(directory/'blobs.tsv.gz','rt') as f:
        return {line.split('\t')[0] for line in f}
fresh=blobs(out)-blobs(PINS)
with gzip.open(out/'anchors.tsv.gz','rt') as f, (stage/'pending.tsv').open('w') as queue:
    for row in f:
        if row.split('\t')[0] in fresh:
            queue.write(row)
pending=set()
for ref,change in review.items():
    if change['change']!='advance':
        pending.add(ref)
scanned=json.loads((out/'census.json').read_text())['counts']
print(len(fresh),'new tip blobs. See pending.tsv and review.json. No new theorem is certified.')
if pending or scanned.get('unavailable') or scanned.get('over-limit'):
    sys.exit('Review changed topology or incomplete scan before adoption.')
