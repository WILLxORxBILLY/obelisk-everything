"""Local proof-script corrections. Use after replay.py, with a local CACHE, or
build just these dependency chains from the SHA-checked frozen inputs here."""
from pathlib import Path
import os, re, json, hashlib, difflib, subprocess, tempfile, sys
here=Path(__file__).resolve().parent
os.chdir(here.parent)
repo=Path(os.environ.get('V6',Path.home()/'Developer/obelisk-v6'))
plan=json.load(open('plan.json'))
env=os.environ.copy()
roots=[repo/'.lake/build/lib/lean',*sorted(repo.glob('.lake/packages/*/.lake/build/lib/lean'))]
with tempfile.TemporaryDirectory() as d:
 seen,search={},{}
 def build(k):
  if k in seen:return
  row=plan[k]
  p=Path('input')/k
  assert hashlib.sha256(p.read_bytes()).hexdigest()==row['sha256']
  stamp=p.parent.name
  for dep in row['deps']:build(dep)
  target=Path(d)/stamp
  patch=stamp in {'0ae3842dec2d73a6','f40e23a01082c47a','3e3222e1ca3e6991'}
  if 'CACHE' in env and not patch and (Path(env['CACHE'])/stamp/'ok').exists():target=Path(env['CACHE'])/stamp
  target.mkdir(exist_ok=True)
  search[k]=list(dict.fromkeys([target]+[t for dep in row['deps'] for t in search[dep]]))
  env['LEAN_PATH']=':'.join(map(str,search[k]+roots))
  obj=target/(p.stem+'.olean')
  if patch:
   before=p.read_text();a=before.splitlines(keepends=True)
   if p.stem=='FiniteTorsion':a[10]=a[10].replace('(Submodule.torsion_isTorsion ℤ A)','Submodule.torsion_isTorsion')
   elif p.stem=='Sixteen':
    a[21]='  exact congrArg (fun x => proj z (atom x)) e\n'
    for n in [50,66]:a[n]=a[n].replace('Pi.single_apply,','')
   elif p.stem=='Kernel':
    a=[re.sub(r'\bRules\b','DraftRules',l) for l in a]
   dest=here/p.name
   dest.write_text(''.join(a))
   (here/(p.stem+'.diff')).write_text(''.join(difflib.unified_diff(before.splitlines(True),a,str(p),str(dest.relative_to(here.parent)))))
   p=dest
  if not obj.exists():
   r=subprocess.run(['lean','-j1','-DwarningAsError=true','--root='+str(p.parent),'-o',obj,p],env=env,stdout=subprocess.PIPE,stderr=subprocess.STDOUT,text=True)
   if patch:(here/(p.stem+'.log')).write_text(r.stdout)
   if r.returncode or re.search(r'(sorryAx|ofReduceBool|ofReduceNat)',r.stdout):print(r.stdout[:1200]);sys.exit(1)
   print('pass',k,flush=True)
  seen[k]=True
 for prefix in ['f40e23a01082c47a','3e3222e1ca3e6991','0ae3842dec2d73a6']:build(next(k for k in plan if k.startswith(prefix)))
