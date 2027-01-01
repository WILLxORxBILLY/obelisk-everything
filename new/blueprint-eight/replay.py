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
    assert i==15
    print('verified 15 source blobs')
def main():
    if not __debug__:raise RuntimeError('Assertions required')
    os.environ['PYTHONDONTWRITEBYTECODE']='1'
    p=argparse.ArgumentParser()
    p.add_argument('--browser',action='store_true')
    p.add_argument('--exe',type=Path)
    a=p.parse_args()
    pins()
    py=(sys.executable,'-B')
    print(check('pins/eight-to-gate-results-20270101.json','node','eight-to-gate-replay-20270101.js',cwd=base/'pins'))
    out=run('node','history-fibre-replay-20270101.js',cwd=base/'pins')
    assert hashlib.sha256(out).hexdigest()==(base/'evidence/history.sha256').read_text().strip()
    print('matched full history-fibre replay')
    print(check('evidence/structure.log',*py,'structure.py'))
    print(check('evidence/costs.log',*py,'costs.py'))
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
        print(check('evidence/commit.log',*py,'commit.py',exe))
        if a.browser:print(check('visual/audit.log',*py,'visual/check.py','--browser'))
        else:print(run(*py,'visual/check.py').decode().strip())
        print(lean.result().decode().strip())
        print(job.result())
    print('Native gate, protected-input test, controls, structural search, ledgers, Rust, Lean and atlas verified')
if __name__=='__main__':main()
