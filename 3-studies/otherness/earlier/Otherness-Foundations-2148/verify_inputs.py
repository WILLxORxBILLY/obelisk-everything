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
old.update(manifest('../Otherness-Foundations-2036'))
for p in ['inputs/frontier','inputs/split']:manifest(p)
found={x['sha256'] for file,field in [('files','path'),('members','member')] for x in rows('records/'+file+'.tsv') if x[field].endswith('.lean')}
pl=json.loads(Path('plan.json').read_text())
target={x['sha256'] for fld in pl.values() for x in fld.values() if x['target']}
assert len(found)==219 and len(found-old)==78
assert found-old<=target
assert len(target-found)==11
assert set(x[:64] for x in Path('records/scan.log').read_text().splitlines()[2:])==found-old
assert all(digest(Path('input')/g/(n+'.lean'))==x['sha256'] for g,group in pl.items() for n,x in group.items())
print('PASS',len(found),'changed Lean hashes, all',len(found-old),'previously absent included plus',len(target-found),'new modules')
allr=rows('history/public.tsv')
v6=[i for i in allr if i['group']=='v6']
assert len(v6)==5275 and len({i['thread'] for i in v6})==272 and len({i['sha256'] for i in v6})==3096
assert len({i['thread'] for i in rows('history/segments.tsv') if i['group']=='v6'})==274
from collections import Counter
parts=[a+'/sources', b+'/sessions','../Otherness-Foundations-2036/sessions','../Otherness-Foundations-2036/sessions/addendum','sessions']
def index(lst):return Counter((i['thread'],int(i['line']),i['utc'],i['role']) for i in lst)
assert index(v6)==index(i for d in parts for i in rows(d+'/messages.tsv'))
print('PASS each of 5275 v6 message locations and roles matched to the five slices')
assert len(rows("sessions/finals.tsv"))==132
assert len(rows("sessions/messages.tsv"))==458
print('PASS project history',len(allr),'index rows, v6 counts reconciled')
