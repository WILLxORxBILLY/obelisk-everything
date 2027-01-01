"""Selected build from raw relation, no archived program on the synthesis path."""
import tempfile,subprocess,resource,shutil,hashlib,time,sys,os,json
from pathlib import Path
start=time.perf_counter()
here=Path(__file__).resolve().parent;os.chdir(here)
tmp=Path(tempfile.mkdtemp());print(tmp,flush=True)
def cp(group,files):
    src=here.parent/group
    for f in files.split():
        p=src/(f if '.' in f else f+'.py')
        t=tmp/group/p.name;t.parent.mkdir(exist_ok=True)
        shutil.copyfile(p,t)
cp('discovery-speed','search packed trial early sparse boundary prune final narrow fuse')
cp('discovery-compact','anonymous compact simplify fusion pairs rebase reuse_search')
cp('discovery-marker','history invariant route tensor machine')
cp('force-discovery','discover')
cp('discovery-care','edit edit.cpp dual.cpp certify late parallel guards lanes')
cp(here.name,'decoder freedom source make_free refit fast rank cut')
src=tmp/here.name
shutil.copyfile('../discovery-marker/machine/raw.bin',tmp/'F')
F=tmp/'F'
path=':'.join(map(str,[src,tmp/'discovery-care',tmp/'discovery-speed',tmp/'discovery-compact']))
steps={'inputs':time.perf_counter()-start}
def call(tag,script,*args):
    t=time.perf_counter()
    env=dict(os.environ,PYTHONPATH=path,OBL='',CORE='',OUT=str(tmp/tag),PATH='')
    subprocess.run([sys.executable,'-S','-B',script+'.py',*args],cwd=src,env=env,check=True)
    steps[tag]=time.perf_counter()-t
    print(tag,steps[tag],flush=True)
t=time.perf_counter()
subprocess.run(['g++','-O3','-std=c++20',tmp/'discovery-care/dual.cpp','-o',tmp/'dual'],check=True)
steps['compile']=time.perf_counter()-t
call('source','source',F)
a=tmp/'source/prefix2.json'
def edit(tag,g,seed,r):
    call(tag,'../discovery-care/edit',g,F,tmp/'dual',str(seed),str(r))
    call('test_'+tag,'../discovery-care/certify',g,F,tmp/tag)
    return tmp/tag/'net.json'
a=edit('d1',a,1,36000)
a=edit('t1',a,3,54000)
call('minimum','decoder',a,F)
a=edit('g1',tmp/'minimum/net.json',1,48000)
call('freedom','make_free',a,F)
a=edit('g7',tmp/'freedom/smallNet.json',7,42000)
call('re','refit',a,F)
# Only now read the earlier results for comparison.
for tag,target in [('d1','trials/d1'),('t1','next/t1'),('minimum','minimum'),('g1','third/g1'),('freedom','freedom'),('g7','guard/g7'),('re','re')]:
    for f in (tmp/tag).iterdir():assert f.read_bytes()==(here/target/f.name).read_bytes(),f
r=resource.getrusage(resource.RUSAGE_CHILDREN);s=resource.getrusage(resource.RUSAGE_SELF)
res=dict(steps=steps,wall=time.perf_counter()-start,cpu=r.ru_utime+r.ru_stime+s.ru_utime+s.ru_stime,peakChildKiB=r.ru_maxrss)
(tmp/'bill.json').write_text(json.dumps(res,indent=1)+'\n')
print(res)
