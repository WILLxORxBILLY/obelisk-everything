import sys,os,tempfile,subprocess,hashlib,json,re,csv,concurrent.futures
from pathlib import Path
p=Path(__file__).resolve().parent;os.chdir(p)
repo=Path(os.environ.get('V6',Path.home()/'Developer/obelisk-v6'))
lib=repo/'.lake/build/lib/lean'
t=tempfile.TemporaryDirectory()
w=Path(os.environ.get('BRANCH_CACHE',t.name));w.mkdir(exist_ok=True)
build=[w,lib,*sorted(repo.glob('.lake/packages/*/.lake/build/lib/lean'))]
env=dict(os.environ,LEAN_PATH=':'.join(map(str,build)))
files={}
for line in csv.DictReader(open('files.tsv'),delimiter='\t'):
 f=Path(line['path'].replace('core/',''));s=f.read_bytes()
 assert hashlib.sha256(s).hexdigest()==line['sha256']
 files[f.stem]=f
dirs={f.parent for f in files.values()}
dirs.update(b for d in list(dirs) for b in d.parents)
for d in sorted(dirs):
 if d==Path('.'): continue
 a=w/d;a.mkdir(parents=True,exist_ok=True)
 for obj in (lib/d).iterdir():
  if obj.name.split('.')[0] in files or d/obj.name in dirs:continue
  if not (a/obj.name).is_symlink() and not (a/obj.name).exists(): (a/obj.name).symlink_to(obj)
def run(args,f):
 r=subprocess.run(['lean','-j1','-DwarningAsError=true',*args],stdout=subprocess.PIPE,stderr=subprocess.STDOUT,env=env,text=True)
 f.write_text(r.stdout.replace(str(w),'CACHE'))
 return not r.returncode and 'sorryAx' not in r.stdout
def verify(group):
 for g in group:
  f=files[g];obj=w/f.with_suffix('.olean')
  if not (w/(g+'.ok')).exists():
   if g=='GraphGauge':
    changed=(w/f)
    changed.write_text(f.read_text().replace('dite_cond_eq_true','dite_eq_left_of_eq_true'))
    opts=['--root='+str(w),changed]
   else:opts=[f]
   if not run(['-o',obj,*opts],Path('logs',g+'.log')):print('FAIL',g,flush=True);continue
   (w/(g+'.ok')).touch()
  name='.'.join(f.with_suffix('').parts)
  if not run(['--run','../ReplayRepairs.lean',name],Path('logs',g+'.kernel')):print('KERNEL ISSUE',g,flush=True);continue
  print('PASS',g,flush=True)
Path('logs').mkdir(exist_ok=True)
gs=[['KrylovPBHCert','KrylovPBHCertFive','KrylovPBHCertSix'],['EvenYCount','EvenYPath','EvenYGraph','SignedCycleN','GramRealisation'],['RegionCompact','RegionAutCompact','QuadraticLawForm']]
gs.append(['LagrangianCount','BosonicCount','SpinBoundaryN'])
gs.extend([[g] for g in files if 'Krylov' not in g and all(g not in a for a in gs)])
if len(sys.argv)>1:gs=[sys.argv[1:]]
with concurrent.futures.ThreadPoolExecutor(3) as ex:list(ex.map(verify,gs))
