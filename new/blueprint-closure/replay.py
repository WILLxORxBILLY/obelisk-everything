"""Run from a checkout or extracted distribution. Requirements in REPLAY.md."""
import argparse,sys,os,csv,subprocess as sp,hashlib,tempfile
from pathlib import Path
from concurrent.futures import ThreadPoolExecutor
BASE=Path(__file__).resolve().parent
def run(*argv,cwd=BASE,env=None):
    return sp.check_output(argv,cwd=cwd,env=env)
def check(log,*args,cwd=BASE):
    x=run(*args,cwd=cwd);y=(BASE/log).read_bytes()
    if x!=y:raise ValueError((log,x[:140],y[:140]))
    return log+' matched'
def pins():
    count=0
    for row in csv.DictReader((BASE/'evidence/pins.tsv').open(),delimiter='\t'):
        z=(BASE/'peers'/row['file']).read_bytes()
        assert hashlib.sha256(z).hexdigest()==row['sha256']
        assert hashlib.sha1(b'blob '+str(len(z)).encode()+b'\0'+z).hexdigest()==row['blob']
        count+=1
    print(count,'source receipts checked')
def main():
    if not __debug__:raise RuntimeError('Enable assertions')
    os.environ['PYTHONDONTWRITEBYTECODE']='1'
    p=argparse.ArgumentParser()
    p.add_argument('--exe',type=Path)
    p.add_argument('--browser',action='store_true')
    a=p.parse_args()
    pins()
    py=(sys.executable,'-B')
    with tempfile.TemporaryDirectory() as w:
        scratch=Path(w).resolve()
        engine=scratch/'engine'
        with ThreadPoolExecutor(max_workers=3) as pool:
            tasks=[]
            def submit(*args,**kwargs):tasks.append(pool.submit(check,*args,**kwargs))
            for f in sorted((BASE/'peers').glob('*.js')):
                submit('peers/'+f.with_suffix('.json').name,'node',f)
            run(*py,'formal.py')
            print(check('evidence/minimal.log',*py,'minimal.py'))
            for file,log in [('Bank','axioms'),('Aperture','aperture')]:
                submit('lean/'+log+'.txt','lean',file+'.lean',cwd=BASE/'lean')
            run('rustc','-Dwarnings','--edition=2021','-O','audit.rs','-o',scratch/'audit')
            print(check('evidence/audit.log',scratch/'audit'))
            if a.exe:
                exe=a.exe.resolve()
            else:
                print(check('../blueprint-dec21/evidence/archive.tsv',*py,'../blueprint-dec21/replay.py',engine))
                run('cargo','build','--release','--quiet','--locked',cwd=engine/'w/fundamental/rust',
                    env=dict(os.environ,CARGO_TARGET_DIR=str(engine/'target')))
                exe=engine/'target/release/obelisk-lang'
            run('bash','build.sh',exe,scratch/'cut')
            print(check('evidence/stop.log',scratch/'cut','native/shared8.obl',*sorted((BASE/'native').glob('Fault8*.obl'))))
            submit('evidence/peers.log',*py,'verify.py',exe,'--peers')
            submit('evidence/fixtures.log',*py,'fixtures/check.py',exe)
            submit('evidence/native.log',*py,'verify.py',exe)
            for source in ('align','extra','seeds'):print(check('evidence/'+source+'.log',*py,source+'.py',exe))
            for source in ['visual','scope']:
                job=py+(source+'/check.py',)
                if a.browser:print(check('evidence/'+source+'.log',*job,'--browser'))
                else:run(*job)
            for t in tasks:print(t.result())
    print('Source, native, arithmetic, formal and visual checks passed.')
if __name__=='__main__':main()
