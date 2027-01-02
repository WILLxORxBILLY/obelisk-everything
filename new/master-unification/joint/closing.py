"""Compute exact release intervals for Master XIII after publication of the proofs."""
from pathlib import Path
import json,sys,subprocess
assert __debug__
def git(*a):return subprocess.check_output(['git',*a]).decode()
def refs(p):return {k:v for v,k in map(str.split,Path(p+'.tsv').read_text().splitlines())}
a,b=map(refs,['intake/refs','closing'])
assert set(a)<=set(b)
delta=[]
for k,t in sorted(b.items()):
    if a.get(k)==t:continue
    assert git('cat-file','-t',t).strip()=='commit'
    c=sorted(git('rev-list',a[k]+'..'+t).splitlines()) if k in a else sorted(git("rev-list",t,"--not",*a.values()).splitlines())
    paths=sorted(filter(None,git('diff','--no-renames','--name-only','-z',a[k],t).split('\0'))) if k in a else sorted(filter(None,git("diff","--no-renames","--name-only","-z",git("merge-base",a["refs/heads/main"],t).strip(),t).split("\0")))
    delta.append(dict(head=k,old=a.get(k),new=t,commits=c,paths=paths,tip=git('show','-s','--format=%s',t).strip()))
summary=dict(heads=len(b),existing_changes=sum(r['old'] is not None for r in delta),new=len(b)-len(a),distinct_commits=len({h for d in delta for h in d['commits']}))
print(summary)
raw=json.dumps(dict(summary=summary,delta=delta),indent=1,ensure_ascii=False)+'\n'
if sys.argv[1:]==['--write']:Path('closing.json').write_text(raw)
assert Path('closing.json').read_text()==raw
for d in delta:print(d['new'][:9],d['head'][11:],d['tip'][:90].rstrip())
