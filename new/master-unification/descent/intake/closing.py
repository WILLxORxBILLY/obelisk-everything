"""Reconstruct the second interval and pin one directly inspected argument per peer."""
from pathlib import Path
import subprocess as sp,json
def git(*a):return sp.check_output(['git',*a],text=True).strip()
def r(f):return {t:s for s,t in map(str.split,Path(f+'.tsv').read_text().splitlines())}
a,b=r('refs'),r('closing')
names='SHARED CROSS-FAMILY PRIMITIVE-CLOSURE-AUDIT SPAREPAIR Payload Eleven Angular COMMON CARRY JOINT Frontier Proof CELLS 01-source QUATERNIONIC-CONTINUUM LIFT PERFECT PLATEAU THEOREM REPORT-50 Cylinder Shared RECOVERY REPORT-91 CONTROL THEOREM'.split()
v=[]
for k,t in sorted(b.items()):
 if t==a[k] or 'master-unification' in k:continue
 paths=git('diff','--name-only',a[k],t).splitlines()
 picks=[p for p in paths if p.endswith('/'+names[len(v)]+'.md')]
 p=picks[-1] if picks else [p for p in paths if p.endswith('.md')][-1]
 v.append(dict(head=k,old=a[k],tip=t,commits=git('rev-list',a[k]+'..'+t).splitlines(),paths=paths,selected=p))
 if __import__('sys').argv[1:] == ['--inspect']:
    doc=git('show',t+':'+p)
    print(len(v),t[:8],p.split('/')[-1],(' '.join(doc.split()))[:320])
out=json.dumps(v,indent=1)+'\n'
if __import__('sys').argv[1:]==['--inspect']:Path('closing.json').write_text(out)
assert len(v)==len(names) and Path('closing.json').read_text()==out
print(len(v),'other heads',len(set(i for s in v for i in s['commits'])),'commits',sum(len(s['paths']) for s in v),'net paths')
