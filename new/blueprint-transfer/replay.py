"""Run the historical language, all native transfers and independent audits."""
import argparse,sys,os,subprocess as sp,tempfile,hashlib
from pathlib import Path
from concurrent.futures import ThreadPoolExecutor
base=Path(__file__).resolve().parent
py=[sys.executable,'-B']
def call(*args,cwd=base,env=None):
    return sp.check_output(args,cwd=cwd,env=env)
def check(log,*args):
    out=call(*py,*args)
    if out!=(base/log).read_bytes():raise ValueError((log,out[:512]))
    return 'matched '+log
def main():
    if not __debug__:raise RuntimeError('assertions required')
    os.environ['PYTHONDONTWRITEBYTECODE']='1'
    p=argparse.ArgumentParser()
    p.add_argument('--exe',type=Path)
    p.add_argument('--browser',action='store_true')
    p.add_argument('--operational-only',action='store_true')
    a=p.parse_args()
    with tempfile.TemporaryDirectory() as work, ThreadPoolExecutor(3) as pool:
        if not a.operational_only:formal=pool.submit(call,*py,'lean/replay.py')
        rust=pool.submit(check,'runtime/rust.log','runtime/replay.py')
        if a.exe:exe=a.exe.resolve()
        else:
            engine=Path(work).resolve()/'engine'
            print(check('../blueprint-dec21/evidence/archive.tsv','../blueprint-dec21/replay.py',engine))
            call('cargo','build','--release','--quiet','--locked',cwd=engine/'w/fundamental/rust',
                env=dict(os.environ,CARGO_TARGET_DIR=str(engine/'target')))
            exe=engine/'target/release/obelisk-lang'
        print(rust.result())
        print(check('evidence/controls.log','controls.py',exe))
        print(check('evidence/costs.log','ledger.py'))
        print(check('evidence/native.log','verify.py',exe))
        frames=pool.submit(check,'evidence/frames.log','kernels.py',exe)
        print(check('visual/cross.log','visual/check.py','--traces','evidence/base.jsonl'))
        if a.browser: print(check('visual/audit.log','visual/check.py','--browser'))
        print(frames.result())
        print(check('evidence/channels.log','channels.py',exe))
        print(check('evidence/corpus.log','corpus.py'))
        if not a.operational_only:print(formal.result().decode().strip())
        print('PASS operational path, monitors, custody controls, signed restoration and actor-free inverse')
if __name__=='__main__':main()
