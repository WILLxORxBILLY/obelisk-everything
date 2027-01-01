"""Check both polarities and every judgment against pinned evidence."""
import json,sys,runpy,os,tempfile,subprocess,hashlib
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path
os.chdir(Path(__file__).resolve().parent)
assert __debug__
h=lambda b:hashlib.sha256(b).hexdigest()
pin='0915b42525b9813d12ab2dc58effe1f08fc95a93:algorithm-20261223/checks/obl_eval2.py'
def validate(src,reverse,t,ref):
    data=json.loads(ref);a=data['payload']
    assert h(json.dumps(a,sort_keys=True,separators=(',',':')).encode())==data['sha256']
    assert a['input']['source_sha256']==h(t.encode())
    r=a['result'];assert r['all_satisfied']==(not reverse)
    rows=r['judgments'];assert len(rows)==sum(l.startswith(('prove ','refute '))for l in t.splitlines())
    for i,j in enumerate(rows):
        assert j['index']==i and j['satisfied']==(not reverse)
        assert (j['mode']+'d'==j['verdict'])==j['satisfied']
    return r
def rust(job):
    f,ref,rev=job
    b=Path(os.environ['WORKDIR'])/'verified/target/debug/obelisk-lang'
    p=subprocess.run([b,'run',f],capture_output=True)
    assert p.returncode==2*rev and p.stdout==ref,(f,p.returncode,p.stderr[:200])
def independent(t,j):
    a=Prog(t);cache={};fn=a.step
    def step(d,u,i):
        key=id(d),u,i
        if key not in cache:cache[key]=fn(d,u,i)
        return cache[key]
    a.step=step
    out=a.run()
    assert len(out)==len(j),(len(out),len(j))
    bad=[(x,y)for x,y in zip(out,j) if x[:3]!=(y['head'],y['mode'],y['satisfied'])]
    assert not bad,str(bad[:1])[:480]
    if 'case orbit ='in t:assert len(cache)==128 and all(v==(i+1)%128 for (_,_,i),v in cache.items())
    if 'case tape ='in t:assert len(cache)==512 and all(v==(i+1)%512 for (_,_,i),v in cache.items())
with tempfile.TemporaryDirectory() as tmp:
    tmp=Path(tmp);jobs=[]
    if len(sys.argv)>1:
        e=tmp/'peer.py';e.write_bytes(subprocess.check_output(['git','show',pin]))
        assert h(e.read_bytes())=='4b0ac2414d5e29bb77823b81e0a350afbd544ad51dc76d72bc12c1680d5c24a0'
        Prog=runpy.run_path(str(e))['Prog']
    for name in ('Trade','Names','Cuts','Pulse','Factor','Exits','Clock'):
        path=Path(name+'.obl');t0=path.read_text()
        for rev,t in enumerate([t0,t0.replace('prove ','swap ').replace('refute ','prove ').replace('swap ','refute ')]):
            ref=(Path('receipts')/(path.name+str(rev)+'.json')).read_bytes()
            r=validate(path,rev,t,ref)
            if len(sys.argv)>1:independent(t,r['judgments'])
            if rev==0:q=r
            else:
                assert q['values']==r['values']
                for j,k in zip(q['judgments'],r['judgments']):
                    for key in ('index','head','goal','verdict','evidence'):assert j[key]==k[key]
            f=tmp/(str(rev)+path.name);f.write_text(t)
            jobs.extend([(f,ref,rev)]*2)
        print(name,len(q['judgments']),h(path.read_bytes()),flush=True)
    if '--full'in sys.argv:
        with ThreadPoolExecutor(max_workers=4)as ex:list(ex.map(rust,jobs[::-1]))
