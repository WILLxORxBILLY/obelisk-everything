#!/usr/bin/env python3
"""Recompile accepted sources and rerun exact/supplementary checks.

Run: uv run --with sympy==1.14.0 python verify_all.py
No model API, write to an external service, chmod, or global configuration change.
"""
from pathlib import Path
import datetime,hashlib,json,os,re,subprocess,sys,time
ROOT=Path(__file__).resolve().parent
MATHLIB_PIN='5ed2965256430c3649e86755f9576b54eca72435'
ALLOWED_AXIOMS={'propext','Classical.choice','Quot.sound'}
PYJOBS=[
 ('kernel','workstreams/01-kernel/check_kernel.py'),
 ('geometry','workstreams/02-geometry/check_geometry.py'),
 ('density','workstreams/03-density/check_density.py'),
 ('receptivity','workstreams/04-receptivity/check_receptivity.py'),
 ('allocation','workstreams/05-allocation/check_model.py'),
 ('adversary','workstreams/06-adversary/check_countermodels.py'),
 ('composition','workstreams/08-composition/witness.py'),
 ('parent-review','workstreams/09-parent-review/independent_checks.py'),
 ('semantic-composition','workstreams/11-semantic-composition/check_semantic_composition.py'),
 ('parent-dynamics','parent_dynamics_checks.py'),
 ('parent-symbolic','parent_symbolic_checks.py'),
 ('audit-regressions','audit_regression_checks.py'),
 ('matching-witness','integrated_witness.py'),
 ('matching-witness-test','test_integrated_witness.py'),
 ('adoption-distribution','workstreams/19-adoption-distribution/exact_checks.py'),
 ('axes-limits','workstreams/20-axes-poles-limits/check_realizations.py'),
 ('unified-realization','workstreams/22-unified-realization/check_unified.py'),
 ('typed-frontier-test','test_typed_frontier.py')]
LEANJOBS=[
 ('legacy-core','workstreams/07-formal/src/ObeliskCore.lean','legacy'),
 ('vacuity-diagnosis','diagnostics/VacuityDiagnosis.lean','diagnostic'),
 ('repaired-core','workstreams/10-formal-repair/ObeliskRepair.lean','core'),
 ('real-analysis','workstreams/12-real-analysis-certificate/Certificate.lean','mathlib'),
 ('geometry-certificate','workstreams/15-geometry-certificate/Certificate.lean','mathlib'),
 ('semantics-certificate','workstreams/16-semantics-certificate/Certificate.lean','mathlib'),
 ('dynamics-certificate','workstreams/17-dynamics-certificate/DynamicsCertificate.lean','mathlib'),
 ('work-certificate','workstreams/18-work-certificate/Certificate.lean','mathlib'),
 ('cone-certificate','workstreams/21-cone-certificate/ConeCertificate.lean','mathlib')]
def sha(path):
 h=hashlib.sha256()
 with Path(path).open('rb') as f:
  for block in iter(lambda:f.read(1024*1024),b''):h.update(block)
 return h.hexdigest()
def clean_lean(text):
 out=[];i=0;depth=0;quoted=False
 while i<len(text):
  if depth:
   if text.startswith('/-',i):depth+=1;i+=2
   elif text.startswith('-/',i):depth-=1;i+=2
   else:i+=1
  elif quoted:
   if text[i]=='\\':i+=2
   elif text[i]=='"':quoted=False;i+=1
   else:i+=1
  elif text.startswith('/-',i):depth=1;i+=2;out.append(' ')
  elif text.startswith('--',i):
   j=text.find('\n',i);i=len(text) if j<0 else j;out.append(' ')
  elif text[i]=='"':quoted=True;i+=1;out.append(' ')
  else:out.append(text[i]);i+=1
 if depth or quoted:raise ValueError('Unclosed Lean comment/string')
 return ''.join(out)
def check_source(text):
 clean=clean_lean(text)
 if re.search(r'\b(sorry|admit|native_decide|run_tac|unsafe)\b|debug\.skipKernelTC',clean):
  raise ValueError('Proof escape or non-kernel shortcut found')
 if re.search(r'^\s*(axiom|constant)\b',clean,re.M):raise ValueError('Custom axiom declaration')
 return True
def output(cmd,cwd=None,env=None):
 p=subprocess.run(cmd,cwd=cwd,env=env,text=True,stdout=subprocess.PIPE,stderr=subprocess.STDOUT,timeout=180)
 if p.returncode:raise RuntimeError(f'Command failed {cmd}:\n{p.stdout}')
 return p.stdout.strip()
def pin_check(project,lean,env):
 head=output(['git','rev-parse','HEAD'],project)
 if head!=MATHLIB_PIN:raise ValueError('Mathlib HEAD pin mismatch')
 for rel in ['lake-manifest.json','lean-toolchain']:
  canonical=subprocess.check_output(['git','show',f'{MATHLIB_PIN}:{rel}'],cwd=project)
  if (project/rel).read_bytes()!=canonical:raise ValueError(f'Mathlib working {rel} differs from pinned source')
 mf=json.loads((project/'lake-manifest.json').read_text());deps=[]
 for p in mf['packages']:
  if p.get('type')!='git':raise ValueError('Unexpected dependency provider')
  observed=output(['git','rev-parse','HEAD'],project/mf['packagesDir']/p['name'])
  deps.append({'name':p['name'],'expected':p['rev'],'observed':observed,'matches':observed==p['rev']})
 if not all(d['matches'] for d in deps):raise ValueError('Dependency HEAD mismatch')
 version=output([str(lean),'--version'],env=env)
 if 'version 4.34.0,' not in version:raise ValueError('Lean version mismatch')
 return {'status':'passed','mathlib_commit':head,'manifest_sha256':sha(project/'lake-manifest.json'),
         'lean_version':version,'lean_binary_sha256':sha(lean),'dependencies':deps}
def main():
 import sympy
 if sympy.__version__!='1.14.0':raise RuntimeError('Use the pinned SymPy 1.14.0 command in this file header')
 started=time.time();outdir=ROOT/'verification-final';outdir.mkdir(exist_ok=True)
 v={'status':'running','started_at':datetime.datetime.now().astimezone().isoformat(),'jobs':[],
    'scope':'Kernel compilation is distinct from symbolic checks and sampled witnesses; legacy-core is retained only to diagnose its vacuous activity interface.'}
 dest=ROOT/'verification.json'
 def save():dest.write_text(json.dumps(v,indent=2)+'\n')
 save()
 try:
  missing=[j[1] for j in PYJOBS+LEANJOBS if not (ROOT/j[1]).is_file()]
  if missing:raise RuntimeError('Missing declared verification inputs: '+repr(missing))
  homes=[Path(os.environ['LEAN_HOME'])] if os.environ.get('LEAN_HOME') else []
  homes += [ROOT/'workstreams/07-formal/toolchain/lean-4.34.0-darwin_aarch64',ROOT/'workstreams/12-real-analysis-certificate/toolchain/lean-4.34.0-darwin_aarch64']
  home=next((h for h in homes if (h/'bin/lean').is_file()),None)
  if home is None:raise RuntimeError('Pinned Lean missing; run the documented bootstrap or set LEAN_HOME')
  project=ROOT/'workstreams/12-real-analysis-certificate/mathlib4';lean=home/'bin/lean';lake=home/'bin/lake'
  env=os.environ.copy();env['PATH']=str(home/'bin')+os.pathsep+env.get('PATH','')
  v['pins']=pin_check(project,lean,env);v['python']=sys.version;v['sympy']=sympy.__version__;save()
  for name,rel in PYJOBS:
   t=time.monotonic();p=subprocess.run([sys.executable,str(ROOT/rel)],cwd=ROOT,env=env,text=True,stdout=subprocess.PIPE,stderr=subprocess.STDOUT,timeout=180)
   record={'id':name,'kind':'supplementary-executed-check','source':rel,'source_sha256':sha(ROOT/rel),'exit_code':p.returncode,'wall_seconds':time.monotonic()-t,'stdout':p.stdout}
   (outdir/(name+'.json')).write_text(json.dumps(record,indent=2)+'\n')
   v['jobs'].append({k:x for k,x in record.items() if k!='stdout'}|{'log':f'verification-final/{name}.json'});save()
   print(name,p.returncode,flush=True)
   if p.returncode:raise RuntimeError(f'{name} failed; see its full log')
  for name,rel,kind in LEANJOBS:
   source=ROOT/rel;check_source(source.read_text());cmd=[str(lean),str(source)];jobenv=env.copy();cwd=ROOT
   if kind=='legacy':cmd=[str(lean),'-o',str(ROOT/'diagnostics/ObeliskCore.olean'),str(source)]
   if kind=='diagnostic':jobenv['LEAN_PATH']=str(ROOT/'diagnostics')
   if kind=='mathlib':cmd=[str(lake),'env','lean',str(source)];cwd=project
   t=time.monotonic();p=subprocess.run(cmd,cwd=cwd,env=jobenv,text=True,stdout=subprocess.PIPE,stderr=subprocess.STDOUT,timeout=240)
   printed={}
   for name_,raw in re.findall(r"'([^']+)' depends on axioms:\s*\[([^\]]*)\]",p.stdout,re.S):
    printed[name_]=[x.strip() for x in raw.split(',') if x.strip()]
   for name_ in re.findall(r"'([^']+)' does not depend on any axioms",p.stdout):
    printed[name_]=[]
   unexpected=sorted({a for deps in printed.values() for a in deps}-ALLOWED_AXIOMS)
   if 'sorryAx' in p.stdout:unexpected.append('sorryAx')
   record={'id':name,'kind':'kernel-compilation-'+kind,'source':rel,'source_sha256':sha(source),'exit_code':p.returncode,'wall_seconds':time.monotonic()-t,'printed_axioms':printed,'unexpected_axioms':unexpected,'warning_count':len(re.findall(r'\bwarning:',p.stdout)),'stdout':p.stdout}
   (outdir/(name+'.json')).write_text(json.dumps(record,indent=2)+'\n')
   v['jobs'].append({k:x for k,x in record.items() if k not in ['stdout','printed_axioms']}|{'log':f'verification-final/{name}.json','printed_axiom_report_count':len(printed)});save()
   print(name,p.returncode,'axiom-reports',len(printed),flush=True)
   if p.returncode or unexpected or not printed:raise RuntimeError(f'{name} failed proof-integrity gate')
  v['status']='passed';v['job_count']=len(v['jobs']);v['finished_at']=datetime.datetime.now().astimezone().isoformat();v['wall_seconds']=time.time()-started;save()
  print(json.dumps({'status':v['status'],'jobs':v['job_count'],'index':str(dest)}))
 except Exception as e:
  v['status']='failed';v['error']=str(e);v['wall_seconds']=time.time()-started;save();raise
if __name__=='__main__':main()
