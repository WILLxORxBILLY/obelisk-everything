"""Cold upstream proof replay including Hermes' 14-gate construction."""
import os,sys,re,tempfile
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parent))
from sources import archive,modules,subprocess
repo,M=(Path(x).resolve()for x in sys.argv[1:3])
texts=archive(repo)
def cmd(*a,**kw):return subprocess.check_output(a,**kw).decode()
lean=cmd('lean','--version').strip()
pin=cmd('git','-C',M,'rev-parse','HEAD').strip()
assert '611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9' in lean
assert pin=='fc4f59e577feb1a4956671bc04ac18aaaf8cd842'
print(lean,pin,sep='\n')
with tempfile.TemporaryDirectory()as tmp:
    w=Path(tmp)
    paths=[w,M/'.lake/build/lib/lean',*sorted((M/'.lake/packages').glob('*/.lake/build/lib/lean'))]
    env=dict(os.environ,LEAN_PATH=os.pathsep.join(map(str,paths)))
    checks=0
    for name in modules:
        path=Path(name.replace('.','/')+'.lean')
        (w/path).parent.mkdir(exist_ok=True,parents=True)
        (w/path).write_text(texts[name])
        print('Checking',name,flush=True)
        result=subprocess.run(['lean','-j2','-o',path.with_suffix('.olean'),path],cwd=w,env=env,text=True,stdout=subprocess.PIPE)
        print(result.stdout,end='',flush=True)
        result.check_returncode()
        deps=re.findall(r'depends on axioms: \[([^\]]*)\]',result.stdout)
        assert len(deps)==texts[name].count('#print axioms')
        assert all(set(x.split(', '))<={'propext','Classical.choice','Quot.sound'}for x in deps)
        checks+=len(deps)
    assert checks==45
    print('PASS',len(modules),'archived modules from source,',checks,'dependency checks')
