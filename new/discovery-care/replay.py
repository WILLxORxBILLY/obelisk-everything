"""End-to-end pricing, starting from the same 65536 bytes as the last study."""
import sys,time,os,json,resource,shutil,tempfile,subprocess,hashlib
from pathlib import Path
if not __debug__:raise RuntimeError('run with assertions')
start=time.perf_counter()
here=Path(__file__).resolve().parent;os.chdir(here)
build=Path(sys.argv[1]).resolve();tmp=Path(tempfile.mkdtemp())
print('Scratch',tmp,flush=True)
steps={};count=0
os.environ.update(PYTHONPATH=str(here.parent/'discovery-speed')+':'+str(here.parent/'discovery-compact'),CORE=str(build/'finite'),OBL=str(build/'engine/w/fundamental/rust/target/release/obelisk-lang'),OUT=str(tmp/'scratch'))
def call(tag,args,isolated=False,**kwargs):
    t=time.perf_counter()
    env={**os.environ,**kwargs}
    if isolated:env.update(PYTHONPATH=str(src/'discovery-compact'),PATH='',CORE='',OBL='')
    s=subprocess.check_output(args,cwd=src/'discovery-speed' if isolated else here,env=env)
    steps[tag]=time.perf_counter()-t
    print(tag,round(steps[tag],4),flush=True)
    return s
def run(tag,script,*args,**opts):
    return call(tag,[sys.executable,'-B',script+'.py',*args],OUT=str(tmp/tag),**opts)
def compare(p,q):
    global count
    if p.is_file():assert p.read_bytes()==q.read_bytes(),(p,q);count+=1
    else:
        assert p.is_dir() and sorted(x.name for x in p.iterdir())==sorted(x.name for x in q.iterdir()),(p,q)
        for x in p.iterdir():compare(x,q/x.name)
F=here.parent/'discovery-marker/machine/raw.bin'
assert hashlib.sha256(F.read_bytes()).hexdigest()==json.loads(Path('horizon/classification.json').read_text())['sha256']
src=tmp/'clean'
for folder,files in [('discovery-speed','search packed trial early sparse boundary prune derive accelerate audit spend direct'),
                     ('discovery-compact','anonymous compact simplify fusion pairs rebase reuse_search quick'),
                     ('discovery-marker','history invariant route tensor machine'),
                     ('force-discovery','discover')]:
    (src/folder).mkdir(parents=True)
    for f in files.split():shutil.copyfile(here.parent/folder/(f+'.py'),src/folder/(f+'.py'))
shutil.copyfile(F,src/'F');steps['input']=time.perf_counter()-start
for k in ['edit','dual']:
    call('compile_'+k,['g++','-std=c++20','-O3',k+'.cpp','-o',tmp/k])
for tag,script,extra,expected in [('start','direct',[],'audit'),('reference','../discovery-compact/quick',['shared'],'shared')]:
    if '--short' in sys.argv:continue
    call(tag,[sys.executable,'-S','-B',script+'.py',src/'F',*extra],isolated=True,OUT=str(tmp/tag))
    compare(tmp/tag/'net.json',here.parent/('discovery-speed' if tag=='start' else 'discovery-compact')/expected/'net.json')
A=here.parent/'discovery-speed/audit/net.json' if '--short' in sys.argv else tmp/'start/net.json'
B=here.parent/'discovery-compact/shared/net.json' if '--short' in sys.argv else tmp/'reference/net.json'
for tag,parent,engine,seed,expected in [
        ('forward',A,'edit',3,'beyond/3'),('ext3',tmp/'forward/net.json','dual',3,'finals/ext3'),
        ('other',B,'edit',7,'reference/7'),('comp3',tmp/'other/net.json','dual',3,'finals/comp3')]:
    if '--short' not in sys.argv:
        run(tag,'edit',parent,F,tmp/engine,str(seed),'42000')
        compare(tmp/tag,here/expected)
    else:
        shutil.copytree(here/expected,tmp/tag)
    run('verify_'+tag,'certify',A if tag in ['forward','ext3'] else B,F,tmp/tag)
run('native','native',tmp/'ext3/net.json',F);compare(tmp/'native',here/'native')
run('horizon','horizon',F);compare(tmp/'horizon',here/'horizon')
run('queue','queue_bench',tmp/'horizon',tmp/'queue.json')
run('timing','timing',tmp);compare(tmp/'timing/logic.h',here/'timing/logic.h')
for x in ['queue.json','timing/results.json']:
    a,b=[json.loads((d/x).read_text()) for d in [tmp,here]]
    assert a['checks']==b['checks']
    if 'compiles' in a:assert [k['source'] for k in a['compiles']]==[k['source'] for k in b['compiles']]
    print(x,a['returns'],a['mixed'],flush=True)
for tag,script,path in [('paths','path',F),('center','center',F),('recurrence','recurrence',tmp/'center.json')]:
    run(tag,script,path,tmp/(tag+'.json'));compare(tmp/(tag+'.json'),here/(tag+'.json'))
assert call('lean',['lean','Dominance.lean'])==Path('Dominance.log').read_bytes()
r=resource.getrusage(resource.RUSAGE_CHILDREN);s=resource.getrusage(resource.RUSAGE_SELF)
result=dict(steps=steps,identical=count,wall=time.perf_counter()-start,cpu=r.ru_utime+r.ru_stime+s.ru_utime+s.ru_stime,peakChildKiB=r.ru_maxrss)
(tmp/'bill.json').write_text(json.dumps(result,indent=1)+'\n')
print(result)
