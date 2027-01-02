"""Rebuild study modules, audit actual axiom dependencies and replay above external imports."""
import os,json,re,hashlib,tempfile,sys,subprocess,concurrent.futures
from pathlib import Path
if not __debug__:raise RuntimeError("Use assertions")
root=Path(__file__).resolve().parent; os.chdir(root)
repo=Path(os.environ.get('V6',Path.home()/'Developer/obelisk-v6'))
prefix=Path(subprocess.check_output(['lean','--print-prefix'],text=True).strip())
lean=prefix/'bin/lean'
assert 'version 4.36.0' in subprocess.check_output([lean,'--version'],text=True)
assert subprocess.check_output(['git','-C',repo,'rev-parse','HEAD'],text=True).strip()=='b52ee00427ee9f7ac1e694f1b616ac3aac4450c8'
deps=[repo/'.lake/build/lib/lean',*sorted(repo.glob('.lake/packages/*/.lake/build/lib/lean'))]
plan=json.loads(Path('plan.json').read_text())
cache=tempfile.TemporaryDirectory(prefix='edition-')
tmp=Path(cache.name)
assert subprocess.check_output(['git','-C',repo/'.lake/packages/mathlib','rev-parse','HEAD'],text=True).strip()=='fc4f59e577feb1a4956671bc04ac18aaaf8cd842'
assert Path('native/Obelisk/Recovery.lean').read_bytes()==(repo/'core/Obelisk/Recovery.lean').read_bytes()
output=Path(os.environ.get('LOGDIR','logs'));output.mkdir(exist_ok=True)
def run(args,w,f):
 env=dict(os.environ,LEAN_PATH=':'.join(map(str,[w,tmp]+deps)))
 proc=subprocess.run([lean,'-j1','-DwarningAsError=true',*args],text=True,stdout=subprocess.PIPE,stderr=subprocess.STDOUT,env=env,timeout=300)
 f.write_text(proc.stdout.replace(str(tmp),'BUILD'))
 if proc.returncode or 'sorryAx' in proc.stdout:raise RuntimeError(str(f)+'\n'+proc.stdout[-700:])
 return proc.stdout
# Lean resolves the entire first matching package directory. Preserve its
# other modules while forcing Recovery to come from the audited source.
(tmp/'Obelisk').mkdir()
for other in (deps[0]/'Obelisk').iterdir():
 if not other.name.startswith('Recovery.'):(tmp/'Obelisk'/other.name).symlink_to(other.resolve())
run(['--root=native','-o',tmp/'Obelisk/Recovery.olean','native/Obelisk/Recovery.lean'],tmp,output/'native.log')
run(['--run','ReplayRepairs.lean','Obelisk.Recovery'],tmp,output/'native-kernel.log')
run(['-o',tmp/'ObeliskAuditEntries.olean','ObeliskAuditEntries.lean'],tmp,output/'setup.log')
def check(g):
 stage='start'
 try:
  w=tmp/g;w.mkdir(exist_ok=True)
  p=root/'input'/g;ld=output/g;ld.mkdir(exist_ok=True)
  for n,d in plan[g].items():
   stage=n
   src=p/(n+'.lean');obj=w/(n+'.olean')
   assert hashlib.sha256(src.read_bytes()).hexdigest()==d['sha256']
   run(['--root='+str(p),'-o',obj,src],w,ld/(n+'.log'))
  names=list(plan[g])
  stage='audit'
  audit=Path('collect.lean.in').read_text().replace('-- INSERT_IMPORTS','\n'.join('import '+n for n in names))
  for m in ['-- INSERT_MODULES','-- INSERT_TARGETS']: audit=audit.replace(m,json.dumps(names)[1:-1])
  (w/'AuditLatest.lean').write_text(audit)
  result=run([w/'AuditLatest.lean'],w,ld/'audit.log')
  stage='replay'
  run(['--run','ReplayRepairs.lean',*names],w,ld/'kernel.log')
  print('PASS',g,len(names),result.count('AXS!'),flush=True)
  return True
 except Exception as ex:print('FAIL',g,stage,str(ex),flush=True);return False
with concurrent.futures.ThreadPoolExecutor(max_workers=int(os.getenv('JOBS',3))) as ex:
 if not all(list(ex.map(check,sys.argv[1:] or list(plan)))):sys.exit(1)
