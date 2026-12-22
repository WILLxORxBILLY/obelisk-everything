from pathlib import Path as P
import csv,re,os,json,hashlib,time,subprocess,sys
root=P.cwd()
v7=root.parent.parent/'obelisk-v7'/'.lake'
lean=P.home()/'.elan/toolchains/leanprover--lean4---v4.36.0/bin/lean'
libs=[v7/'build/lib/lean']+[x for x in (v7/'packages').glob('*/.lake/build/lib/lean') if x.is_dir()]
meta="""import Lean
import MODULE
open Lean in
#eval show MetaM Unit from do
  let env ← getEnv
  if let some idx := env.getModuleIdx? """+chr(96)+"""MODULE then
    let modData := env.header.moduleData[idx]!
    for name in modData.constNames do
      if let some cinfo := env.find? name then
        if cinfo matches .thmInfo _ then
          if !name.isInternal then
            let axs ← collectAxioms name
            IO.println s!"CHECKED {name} {axs}"
"""
def run(group,p,timeout=220,dirs=[]):
 p=P(p);wd=root/'work'/'lean'/group;wd.mkdir(parents=True,exist_ok=True)
 data=p.read_bytes();h=hashlib.sha256(data).hexdigest()
 if re.search(rb'IO\.Process|run_cmd|extern "|unsafe def|IO\.FS\.',data): print('NEEDS REVIEW',p,flush=True);return
 if p.name in ['Solution.lean','Challenge.lean'] and b'sorry' in data and p.name=='Challenge.lean':return
 (wd/p.name).write_bytes(data)
 env=dict(os.environ,LEAN_PATH=os.pathsep.join(map(str,[wd]+dirs+libs)),LEAN_NUM_THREADS='1')
 out=wd/(p.stem+'.log');ax=wd/(p.stem+'.axioms')
 def invoke(args,f,limit):
  with f.open('wb') as log:
   try:return subprocess.run([str(lean),'-j1','-M','8200',*args],cwd=wd,env=env,stderr=subprocess.STDOUT,stdout=log,timeout=limit).returncode
   except subprocess.TimeoutExpired:return 124
 st=time.time();print('checking',group,p.name,flush=True)
 result=invoke(['-o',p.stem+'.olean',p.name],out,timeout)
 lines=[];status='';axs=set()
 if result==0:
  (wd/'ReadAxioms.lean').write_text(meta.replace('MODULE',p.stem))
  status=invoke(['ReadAxioms.lean'],ax,100)
  lines=[l for l in ax.read_text().splitlines() if l.startswith('CHECKED ')]
  for l in lines:
   for a in re.findall(r'\[(.*?)\]',l):
    axs.update(a.replace(',',' ').split())
 errors=[l for l in out.read_text(errors='replace').splitlines() if 'error' in l][:2]
 with open(root/'Proofs.csv','a') as f:
  csv.writer(f).writerow([group,p.name,p,h,result,status,len(lines),' '.join(sorted(axs)),round(time.time()-st,2),out.relative_to(root),' '.join(errors)[:360]])
 print(result,status,len(lines),axs,round(time.time()-st,2),flush=True)
 return result
if __name__=='__main__':
 with open('Proofs.csv','w') as f:csv.writer(f).writerow(['group','file','source','SHA-256','Lean exit','axioms exit','theorem entries','axioms','seconds','log','first diagnostics'])
 a=list(csv.DictReader(open('../obelisk-results-20261220/audit-match.csv',encoding='utf-8-sig')))
 def order(x):return (0 if 'no matching' in x['prior_status_and_match'] else 2 if x['file'].endswith(('ColumnBoundStrictness.lean','Probe.lean')) else 1,P(x['file']).stat().st_size)
 for r in sorted(a,key=order):run(r['id'],r['file'])
 for g,m in [('parity-wyner','M08'),('rectangular-harper','M03'),('two-port-visibility','M07')]:
  folder=P.home()/'ArkenOS/obelisk-v7-ship/palomar'/g
  done=set()
  def add(p):
   if p in done or not p.is_file():return
   done.add(p)
   for x in re.findall('^(?:public )?import (\\w+)',p.read_text(),re.M):add(folder/(x+'.lean'))
   run(m,p,300)
  add(folder/'Solution.lean')
