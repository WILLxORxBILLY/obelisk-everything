"""Meter complete experimental regeneration including alternate searches and compilation."""
from pathlib import Path
import sys,subprocess,os,resource,json,shutil,tempfile,time
if not __debug__:raise RuntimeError('assertions required')
start=time.perf_counter()
here=Path(__file__).resolve().parent
build=Path(sys.argv[1]).resolve()
tmp=Path(tempfile.mkdtemp())
os.chdir(here)
os.environ.pop('OUT',None);os.environ.pop('PYTHONPATH',None)
os.environ.update(OBL=str(build/'engine/w/fundamental/rust/target/release/obelisk-lang'),CORE=str(build/'finite'))
print('Scratch',tmp,flush=True)
cost={};count=0
def call(name,*args,cwd=here,**env):
    t=time.perf_counter()
    r=subprocess.check_output(args,cwd=cwd,env={**os.environ,**env})
    cost[name]=time.perf_counter()-t
    return r
def files(p):
    return {str(x.relative_to(p)):x.read_bytes() for x in p.rglob('*') if x.is_file()}
def audit(k,*args):
    global count
    call(k,sys.executable,'-B',k+'.py',*args,OUT=str(tmp/k))
    r=files(tmp/k);assert r and r==files(here/k),k
    count+=len(r)
    print('Identical',k,len(r),flush=True)
for mod in ['Compact','Reverse']:
    r=call(mod,'lean',mod+'.lean')
    assert b'sorry' not in r and r==Path(mod+'.log').read_bytes()
    print('Lean matched',mod,flush=True)
    count+=1
# Copy only code and the relation, without old outputs, tool access or Git inputs.
t=time.perf_counter()
src=tmp/'clean'
for folder,names in [('discovery-compact','compact pairs fusion rebase simplify anonymous quick reuse_search'),
                      ('discovery-marker','history tensor route invariant'),('force-discovery','discover')]:
    (src/folder).mkdir(parents=True)
    for name in names.split():
        shutil.copyfile(here.parent/folder/(name+'.py'),src/folder/(name+'.py'))
bank=here.parent/'discovery-marker/machine/raw.bin'
shutil.copyfile(bank,src/'F')
cost['copy']=time.perf_counter()-t
call('anonymous',sys.executable,'-S','-B','discovery-compact/anonymous.py','F',
     OUT=str(tmp/'anonymous'),cwd=src,PATH='',OBL='',CORE='')
assert files(tmp/'anonymous')==files(here/'anonymous')
count+=2
print('Matched isolated net and reading',flush=True)
for k in ['quick','shared']:
    args=['shared'] if k=='shared' else []
    call(k,sys.executable,'-S','-B','discovery-compact/quick.py','F',*args,
         OUT=str(tmp/k),cwd=src,PATH='',OBL='',CORE='')
    assert files(tmp/k)==files(here/k)
    count+=len(files(tmp/k))
assert json.loads((tmp/'shared/search.json').read_text())['rows']==json.loads((here.parent/'discovery-marker/tensor/shift.json').read_text())
print('All 968 scores matched',flush=True)
audit('certify',bank,tmp/'anonymous')
audit('compact')
audit('pairs')
audit('fusion',tmp/'pairs')
audit('rebase',tmp/'fusion')
audit('simplify',tmp)
for a,b in [('anonymous','rebase'),('quick','compact'),('shared','compact')]:
    x=json.loads((tmp/a/'net.json').read_text())
    y=json.loads((tmp/'simplify'/(b+'.json')).read_text())
    def wire(j):return j if j<2 or j>=15 else (j-2-3)%13+2
    x['nodes']=[[op,*sorted((wire(i),wire(j)))] for op,i,j in x['nodes']]
    assert x==y
print('Rewired isolated nets identical',flush=True)
audit('transport_check',tmp)
call('CPU',sys.executable,'-B','bench.py',tmp,tmp/'cpu.json',OUT=str(tmp/'scratch'))
b=json.loads((tmp/'cpu.json').read_text())
old=json.loads(Path('timing-cpu.json').read_text())
assert b['source']==old['source'] and b['checks']==old['checks']
print('Same generated C and checksums',b['totals'])
ru=resource.getrusage(resource.RUSAGE_CHILDREN)
s=resource.getrusage(resource.RUSAGE_SELF)
bill=dict(wall=time.perf_counter()-start,steps=cost,cpu=ru.ru_utime+ru.ru_stime+s.ru_utime+s.ru_stime,
          childPeakKiB=ru.ru_maxrss,identical=count)
(tmp/'timing.json').write_text(json.dumps(bill,indent=2)+'\n')
print(bill)
