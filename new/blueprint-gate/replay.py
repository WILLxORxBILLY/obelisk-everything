"""Offline replay driver. Tool versions and requirements in REPLAY.md."""
import csv,os,sys,tempfile,hashlib,subprocess as sp,argparse
from pathlib import Path
from concurrent.futures import ThreadPoolExecutor
base=Path(__file__).resolve().parent
def run(*args,cwd=base,env=None):
    return sp.check_output(args,cwd=cwd,env=env)
def check(log,*args,cwd=base):
    output=run(*args,cwd=cwd)
    expected=(base/log).read_bytes()
    if output!=expected:raise ValueError((log,output[:200],expected[:200]))
    return 'matched '+log
def pins():
    with (base/'pins.tsv').open() as f:
        for i,row in enumerate(csv.DictReader(f,delimiter='\t'),1):
            b=(base/row['file']).read_bytes()
            assert hashlib.sha256(b).hexdigest()==row['sha256']
            assert hashlib.sha1(b'blob '+str(len(b)).encode()+b'\0'+b).hexdigest()==row['blob']
    assert i==6
    print('verified six pinned sources')
def supplement(exe,browser):
    py=(sys.executable,'-B')
    print(check('evidence/ledger.log',*py,'ledger.py'))
    print(check('evidence/quick.json',*py,'run.py',exe,'tenE096ABC','--require-source','native/tenE096ABC.obl'))
    for f in ['Omit','Duplicate','WrongActor','BrokenGraph','RenewA','BothA','MissingRepair','StaleB','WrongChart']:
        j=sp.run([*py,'run.py',exe,'tenE096ABC','--require-source',f'native/{f}.obl'],cwd=base,capture_output=True)
        assert j.returncode==2 and b'source differs' in j.stderr
    print('Nine altered programs refused by the optional external source check')
    if browser:print(check('lift/replay.log',*py,'lift/build.py','--browser'))
    else:run(*py,'lift/build.py')
def main():
    if not __debug__:raise RuntimeError('Assertions required')
    os.environ['PYTHONDONTWRITEBYTECODE']='1'
    p=argparse.ArgumentParser()
    p.add_argument('--browser',action='store_true')
    p.add_argument('--exe',type=Path)
    a=p.parse_args()
    pins()
    py=(sys.executable,'-B')
    print(check('pins/nine-role-gate-results-20270101.json','node','nine-role-gate-replay-20270101.js',cwd=base/'pins'))
    print(check('evidence/sparse.log',*py,'sparse.py'))
    print(check("evidence/versions.log",*py,"versions.py"))
    with tempfile.TemporaryDirectory() as scratch, ThreadPoolExecutor(2) as pool:
        lean=pool.submit(run,*py,'lean/replay.py')
        rust=pool.submit(run,*py,'audit/replay.py')
        if a.exe:exe=a.exe.resolve()
        else:
            engine=Path(scratch).resolve()/'engine'
            print(check('../blueprint-dec21/evidence/archive.tsv',*py,'../blueprint-dec21/replay.py',engine))
            run('cargo','build','--release','--quiet','--locked',cwd=engine/'w/fundamental/rust',
                env=dict(os.environ,CARGO_TARGET_DIR=str(engine/'target')))
            exe=engine/'target/release/obelisk-lang'
        print(rust.result().decode().strip())
        job=pool.submit(check,'evidence/native.log',*py,'verify.py',exe)
        print(check('evidence/controls.log',*py,'controls.py',exe))
        print(check('evidence/tour.log',*py,'tour.py',exe))
        if a.browser:print(check('visual/audit.log',*py,'visual/check.py','--browser'))
        else:print(run(*py,'visual/check.py').decode().strip())
        print(lean.result().decode().strip())
        print(job.result())
        supplement(exe,a.browser)
    print('Gate, controls, sparse lift, native tour, Rust traces, Lean checks and visualization verified')
if __name__=='__main__':main()
