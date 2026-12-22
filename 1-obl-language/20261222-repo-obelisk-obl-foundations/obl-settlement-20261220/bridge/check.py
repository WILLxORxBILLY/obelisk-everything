"""Kernel check the new modules, inspect actual axiom dependencies and match IDs."""
import json,sys,re,hashlib,subprocess,collections,os,concurrent.futures
from pathlib import Path
D=Path(__file__).resolve().parent
L=os.getenv('LEAN',str(Path.home()/'.elan/toolchains/leanprover--lean4---v4.36.0/bin/lean'))
env=dict(os.environ,LEAN_PATH=str(D))
def sha(b):return hashlib.sha256(b).hexdigest()
def run(args,body=None):
 return subprocess.run([L,'-j','2',*args],env=env,cwd=D,input=body,stdout=subprocess.PIPE,stderr=subprocess.STDOUT)
def check(module,names):
 path=D/(module+'.lean')
 source=path.read_bytes()
 assert not re.search(rb'\b(sorry|axiom|native_decide|admit|unsafe)\b',source)
 if module=='Kernel':
  proc=run(['-o','Kernel.olean','Kernel.lean'])
  if proc.returncode:raise RuntimeError(proc.stdout.decode()[:1600])
 body=source+b''.join(('\n#print axioms '+n+'\n').encode() for n in names)
 proc=run(['--stdin'],body);out=proc.stdout.decode()
 if proc.returncode or 'error:' in out:
  print(module,out[:650],flush=True);raise ValueError(module)
 results={}
 for line in out.splitlines():
  m=re.fullmatch("'([^']+)' (?:does not depend on any axioms|depends on axioms: \\[(.*)\\])",line)
  assert m,line
  name,ax=m.groups();results[name]=ax or ''
  assert set(results[name].split(', '))<=set(['','propext','Quot.sound','Classical.choice']),line
 assert sorted(results)==sorted(names)
 print(module,len(names),collections.Counter(results.values()),flush=True)
 return dict(module=module,file_hash=sha(source),stdout_hash=sha(proc.stdout),axioms=results)
if __name__=='__main__':
 assert __debug__
 data=json.loads((D/'links.json').read_bytes())
 lib=check('Kernel',['OblStudy.'+n for n in ['xor_read','and_read','same_spec','low_bit','covers_spec','fibre_spec','force_spec']])
 mods=collections.defaultdict(list)
 for p in data['programs']:
  lines=(D/(p['module']+'.lean')).read_text().splitlines()
  for t in p['judgments']:
   line=lines[t['leanLine']-1]
   assert line==f"theorem j{t['idx']} : {t['goal']} := by decide +kernel"
   mods[p['module']].append(t['declaration'])
 with concurrent.futures.ThreadPoolExecutor(3) as pool: banks=list(pool.map(lambda k:check(k,mods[k]),sorted(mods)))
 result=dict(lean=run(['--version']).stdout.decode().strip(),files={n:sha((D/n).read_bytes()) for n in ['links.json','bind.py','check.py']},lib=lib,banks=banks)
 assert sum(len(v['axioms']) for v in banks)==3936
 (D/'checked.json').write_text(json.dumps(result,indent=1)+'\n')

