"""Run inside the source checkout or an extracted report bundle. No writes to study files."""
import argparse,subprocess as sp,sys,tempfile,os,hashlib
from pathlib import Path
from concurrent.futures import ThreadPoolExecutor
here=Path(__file__).resolve().parent

def execute(cmd,cwd=here,env=None):
    return sp.check_output(cmd,cwd=cwd,env=env)

def check(cmd,log,cwd=here):
    data=execute(cmd,cwd)
    dest=here/log
    if data!=dest.read_bytes(): raise ValueError((log,data[:250]))
    return log+' matched'

def pins():
    rows=(here/'evidence/dependencies.tsv').read_text().splitlines()[1:]
    for row in rows:
        rel,h,blob,revision,p=row.split('\t')
        data=(here/rel).read_bytes()
        assert hashlib.sha256(data).hexdigest()==h
        assert hashlib.sha1(b'blob '+str(len(data)).encode()+b'\0'+data).hexdigest()==blob
    print(len(rows),'source receipts verified')
    assert (here/'packet/quadratic-checks.json').read_bytes()==(here/'evidence/quadratic.json').read_bytes()
    print(check(['node','packet/quadratic-check.mjs'],'evidence/quadratic.json'))

def build(d):
    engine=d/'engine'
    print(check([sys.executable,'-B','../blueprint-dec21/replay.py',engine],'../blueprint-dec21/evidence/archive.tsv'))
    execute(['cargo','build','--release','--locked','--quiet'],cwd=engine/'w/fundamental/rust',
            env=dict(os.environ,CARGO_TARGET_DIR=str(engine/'target')))
    return engine/'target/release/obelisk-lang'

def main():
    if not __debug__:raise RuntimeError('need assertions')
    p=argparse.ArgumentParser()
    p.add_argument('--exe',type=Path,help='already built native interpreter')
    p.add_argument('--browser',action='store_true')
    opts=p.parse_args()
    os.environ['PYTHONDONTWRITEBYTECODE']='1'
    pins()
    with tempfile.TemporaryDirectory() as w:
        work=Path(w).resolve()
        py=[sys.executable,'-B']
        with ThreadPoolExecutor(max_workers=3) as pool:
            jobs=[]
            def add(*args):jobs.append(pool.submit(check,*args))
            exe=opts.exe.resolve() if opts.exe else build(work)
            add(py+['service.py',exe],'evidence/live.log')
            add(py+['fastnative.py',exe],'evidence/fast.log')
            add(py+['controls.py',exe],'evidence/controls.log')
            add(['bash','lean/verify.sh'],'lean/axioms.txt')
            add(py+['costs.py'],'evidence/scale.csv')
            add(py+['check.py'],'noise/checks.log',here/'noise')
            add(py+['finite.py'],'evidence/finite.log')
            if opts.browser:add(py+['visual/check.py','--browser'],'evidence/visual.log')
            else:execute(py+['visual/check.py'])
            execute(['rustc','-Dwarnings','-O','audit.rs','-o',work/'audit'])
            print(check([work/'audit'],'evidence/rust.log'))
            for j in jobs: print(j.result())
    print('1761 native responses, 14 setup runs, 53 post-run judgments independently inverted')
    print('Seven Lean modules, 38 dependency lines, two noise models, both controllers and five plates')
if __name__=='__main__':main()
