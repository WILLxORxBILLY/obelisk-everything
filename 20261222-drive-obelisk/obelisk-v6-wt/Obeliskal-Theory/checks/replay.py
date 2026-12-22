"""Rebuild the frozen source selection. No Lake builds or edits in the reference checkout."""
import subprocess,os,re,hashlib,tempfile,json,sys,datetime
from pathlib import Path
out=Path(__file__).resolve().parent
repo=Path(os.environ.get('V6',Path.home()/'Developer/obelisk-v6'))
os.chdir(out)
plan=json.loads(Path('plan.json').read_text())
ld=out/'logs';ld.mkdir(exist_ok=True)
frozen=out/'input'
env=os.environ.copy()
prefix=Path(subprocess.check_output(['lean','--print-prefix'],text=True).strip())
binary=str(prefix/'bin/lean')
assert 'version 4.36.0' in subprocess.check_output([binary,'--version'],text=True)
assert subprocess.check_output(['git','-C',repo,'rev-parse','HEAD'],text=True).strip()=='b52ee00427ee9f7ac1e694f1b616ac3aac4450c8'
build=[repo/'.lake/build/lib/lean',*sorted(repo.glob('.lake/packages/*/.lake/build/lib/lean'))]
with tempfile.TemporaryDirectory(prefix='ob-check-') as temp:
 w=Path(temp)
 if 'CACHE' in env:w=Path(env['CACHE']);w.mkdir(exist_ok=True)
 passed={};paths={};fail={}
 fp=open(out/'replay.tsv','w')
 print('result\tfile\tsha256\tlog\tchecked_utc',file=fp)
 for n,(key,row) in enumerate(plan.items()):
  p=frozen/key;stamp=Path(key).parent.name;local=w/stamp;local.mkdir(exist_ok=True)
  assert row['sha256']==hashlib.sha256(p.read_bytes()).hexdigest()
  deps=row['deps']
  paths[key]=list(dict.fromkeys([local]+[x for q in deps for x in paths[q]]))
  env['LEAN_PATH']=':'.join(map(str,paths[key]+build))
  obj=local/(p.stem+'.olean');log=ld/(stamp+'-'+p.stem+'.log')
  if any(q not in passed for q in deps):
   status='dependency'; log.write_text('Blocked by '+str([q for q in deps if q not in passed]))
  elif obj.exists() and log.exists() and (local/'ok').is_file():status='pass'
  else:
   try:
    r=subprocess.run([binary,'-j1','-DwarningAsError=true','--root='+str(p.parent),'-o',obj,p],env=env,stderr=subprocess.STDOUT,stdout=subprocess.PIPE,text=True,timeout=220)
    log.write_text(r.stdout)
    status='pass' if r.returncode==0 and not re.search(r'(sorryAx|Lean\.ofReduceBool|Lean\.ofReduceNat|failed to)',r.stdout) else 'fail'
    if status=='pass':(local/'ok').touch()
   except subprocess.TimeoutExpired:status='timeout';log.write_text('Exceeded 220 seconds')
  if status=='pass':passed[key]=1
  else:fail[key]=status
  if status!='pass' or n%15==0:print(n+1,len(passed),status,row['original'],flush=True)
  print(status,row['original'],row['sha256'],str(log.relative_to(out)),datetime.datetime.utcnow().isoformat()+'Z',sep='\t',file=fp,flush=True)
 print('Result',len(passed),'of',len(plan),'passed',flush=True)
 if fail:sys.exit(1)
