"""Check change windows against actual immutable heads, independent of live remote names."""
from pathlib import Path
import subprocess as sp,json,sys
def git(*cmd):return sp.check_output(['git',*cmd],text=True).strip()
def refs(f):return {k:v for v,k in map(str.split,Path(f).read_text().splitlines())}
a,b=refs('../../quaternion/closing/refs.tsv'),refs('refs.tsv')
assert a.keys()<=b.keys()
ledger=[]
seen=set()
for k,v in sorted(b.items()):
 if a.get(k)==v:continue
 if k in a:base=a[k]
 else:
  fresh=git('rev-list',v,'--not',*a.values()).splitlines()
  base=git('rev-parse',fresh[-1]+'^')
  assert set(fresh)==set(git('rev-list',base+'..'+v).splitlines())
 assert git('merge-base',base,v)==base
 log=git('log','--reverse','--format=%H %s',base+'..'+v).splitlines()
 seen.update(r[:40] for r in log)
 paths=git('diff','--no-renames','--name-only',base,v).splitlines()
 ledger.append(dict(ref=k,base=base,previous=a.get(k),tip=v,commits=log,paths=paths))
t=json.dumps(ledger,ensure_ascii=False,indent=1)+'\n'
if '--write' in sys.argv:Path('delta.json').write_text(t)
assert Path('delta.json').read_text()==t
print(len(b),'heads',len(ledger),'changes',len(b)-len(a),'new',len(seen),'distinct commits',sum(len(r['paths'])for r in ledger),'net paths counted by head')
g=json.loads(Path('graph.json').read_text())
assert all(any('/'+r['tip']+'/' in n['source'] for n in g['nodes'])for r in ledger)
for n in g['nodes']:
 if n['source'].startswith('https:'):
  rev,p=n['source'].split('/blob/')[1].split('/',1)
  assert len(git('rev-parse',rev+':'+p))==40
 else:assert Path(n['source']).exists()
assert all(any(n['id']==e[k]for n in g['nodes'])for e in g['edges']for k in ['from','to'])
print(len(g['nodes']),'statements',len(g['edges']),'typed links')
