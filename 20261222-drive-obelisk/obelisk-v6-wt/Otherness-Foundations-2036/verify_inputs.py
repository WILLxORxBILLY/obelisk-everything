"""Account for all changed Lean digests and compare the frozen editions."""
import os,hashlib,csv,json
from pathlib import Path
if not __debug__: raise RuntimeError("Use assertions")
os.chdir(Path(__file__).resolve().parent)
def digest(p):
    h=hashlib.sha256()
    with p.open('rb') as f:
        for x in iter(lambda:f.read(1<<20),b''):h.update(x)
    return h.hexdigest()
def manifest(folder):
    d=Path(folder);rows=(d/'SHA256SUMS').read_text().splitlines()
    out=set()
    for r in rows:
        h,f=r.split('  ',1);assert digest(d/f)==h,(d,f)
        out.add(h)
    print('PASS',d,len(rows),'saved hashes')
    return out
def rows(p):
    with open(p) as f:return list(csv.DictReader(f,delimiter='\t'))
a,b='../Obeliskal-Theory','../Otherness-Discoveries-2006'
old=manifest(a)|manifest(b)|{x['lean_sha256'] for x in rows(b+'/archive-lean.tsv')}
manifest('inputs/strength')
manifest('inputs/clock')
assert Path('records/heads.tsv').read_bytes()==Path(b,'live-refs.tsv').read_bytes()
files=rows('records/files.tsv');members=rows('records/members.tsv')
assert len(files)==297 and len(members)==336
lean={r['sha256'] for r in files+members if r.get('path',r.get('member')).endswith('.lean')}
current=set()
plan=json.loads(Path("plan.json").read_text())
for g,items in plan.items():
    for n,d in items.items():
        h=digest(Path("input",g,n+'.lean'));assert h==d['sha256']
        current.add(h)
assert len(lean)==41 and len(lean-old)==5 and not lean-(old|current)
assert {r['sha256'] for r in rows('checks.tsv')}==current
print("PASS 8 remote heads, 41 Lean contents including 5 outside previous holdings, 0 unmatched")
assert digest(Path('inputs/strength/Strength.lean')) in current
assert digest(Path('records/results/Data.json'))==digest(Path('inputs/strength/Data.json'))
assert digest(Path('records/results/Menus.json'))==digest(Path('inputs/clock/Menus.json'))==digest(Path('inputs/strength/Menus.json'))
print('PASS experimental arrays and later Lean file')
assert len(rows('sessions/messages.tsv'))==84 and len(rows('sessions/finals.tsv'))==20
assert len(rows('sessions/segments.tsv'))==13
print('PASS thread metadata')
manifest('inputs/outlet')
late=rows('records/addendum/files.tsv')+rows('records/addendum/members.tsv')
inc={r['sha256'] for r in late if r.get('path',r.get('member')).endswith('.lean')}
initial={r['sha256'] for r in rows('records/addendum/baseline.tsv')}
test=Path('inputs/drafts/change-geometry/Test.lean')
assert len(inc)==39 and len(inc-(initial|old))==22
assert inc-(current|old)=={digest(test)}
assert all(l.startswith(('import ','#check ')) for l in test.read_text().splitlines() if l.strip())
print('PASS 39 late Lean contents, 22 outside prior holdings and first build. Only the scratch #check queries fall outside the proof plan.')
