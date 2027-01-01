"""Cold rebuild and two compiles from the stripped bank. No controller supplied."""
import argparse,os,sys,subprocess as sp,tempfile,shutil,hashlib
from pathlib import Path
from concurrent.futures import ThreadPoolExecutor
src=Path(__file__).resolve().parent
py=[sys.executable,'-B']
def check(log,*args):
    b=sp.check_output([*py,*args],cwd=src)
    if (src/log).read_bytes()!=b:raise ValueError((log,b[:450]))
    return 'matched '+log
def core(w):
    sp.run(['bash','core/build.sh',w/'finite'],cwd=src,check=True)
    return check('core/smoke.log','core/smoke.py',w/'finite')
def hashes(d):
    return {str(f.relative_to(d)):hashlib.sha256(f.read_bytes()).hexdigest()
        for part in ['generated','evidence','native'] for f in (d/part).rglob('*') if f.is_file()}
def main():
    assert __debug__
    opts=argparse.ArgumentParser()
    opts.add_argument('--exe',type=Path)
    opts.add_argument('--browser',action='store_true')
    a=opts.parse_args()
    os.environ['PYTHONDONTWRITEBYTECODE']='1'
    sp.run(['sha256sum','-c','--quiet','pins.sha256'],cwd=src,check=True)
    with tempfile.TemporaryDirectory() as tmp, ThreadPoolExecutor(4) as pool:
        w=Path(tmp).resolve()
        smoke=pool.submit(core,w)
        formal=pool.submit(check,'lean/checks.log','lean/replay.py')
        if a.exe:exe=a.exe.resolve()
        else:
            engine=w/'engine'
            print(check('../blueprint-dec21/evidence/archive.tsv','../blueprint-dec21/replay.py',engine))
            sp.run(['cargo','build','--release','--quiet','--locked'],cwd=engine/'w/fundamental/rust',
                   env=dict(os.environ,CARGO_TARGET_DIR=str(engine/'target')),check=True)
            exe=engine/'target/release/obelisk-lang'
        print(smoke.result())
        prob=pool.submit(check,'lean/probe.log','lean/probe.py',exe)
        vis=pool.submit(check,'visual/audit.log','visual/check.py','--browser') if a.browser else pool.submit(sp.check_output,[*py,'visual/check.py'],cwd=src)
        def build(i):
            d=w/str(i)
            shutil.copytree(src/'compiler',d/'compiler')
            (d/'pins').mkdir()
            shutil.copyfile(src/'pins/service.rs',d/'pins/service.rs')
            shutil.copyfile(src/'contract.json',d/'contract.json')
            assert not hashes(d)
            log=sp.check_output([*py,'compiler/make.py'],cwd=d,env=dict(os.environ,FINITE=str(w/'finite'),OBL=str(exe),DEST=str(d)))
            (d/'evidence/build.log').write_bytes(log)
            got=hashes(d)
            assert got['generated/controller.tsv']=='1aa504c033feafe961c0056f18c3b662681ff6e934c4bfce52ae26d36342931f'
            return got
        builds=[pool.submit(build,i) for i in range(2)]
        print(formal.result())
        print(prob.result())
        print(vis.result() if a.browser else vis.result().decode().strip())
        expected=hashes(src)
        for i,job in enumerate(builds):
            got=job.result()
            bad=[f for f in sorted(set(got)|set(expected)) if got.get(f)!=expected.get(f)]
            assert not bad,bad
            print('Stripped build',i+1,'matched',len(got),'files byte for byte')
        print((src/'evidence/build.log').read_text(),end='')
        print('PASS two independent builds and native, Core, Rust, Lean and atlas replay')
if __name__=='__main__':main()
