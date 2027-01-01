"""Reproduce every numerical receipt and rebuild in scratch. Never alter the historical sources."""
import argparse,os,sys,subprocess as sp,tempfile,json
from pathlib import Path
from concurrent.futures import ThreadPoolExecutor
s=Path(__file__).resolve().parent
old=s.parent/'blueprint-symbolic'
archive=s.parent/'blueprint-dec21'
def main():
    if not __debug__:raise RuntimeError('Use Python with assertions enabled')
    p=argparse.ArgumentParser()
    p.add_argument('--browser',action='store_true')
    p.add_argument('--exe',type=Path)
    p.add_argument('--finite',type=Path)
    a=p.parse_args()
    with tempfile.TemporaryDirectory() as d, ThreadPoolExecutor(3) as pool:
        t=Path(d)
        env=dict(os.environ,PYTHONDONTWRITEBYTECODE='1',CARGO_TARGET_DIR=str(t/'cargo'))
        def run(*args,cwd=s,e=None):
            return sp.check_output(args,cwd=cwd,env=e or env)
        def check(dest,*args):
            v=run(sys.executable,'-B',*args)
            if v!=(s/dest).read_bytes():raise ValueError((dest,v[-500:]))
            return 'Matched '+dest
        def historical():
            if a.exe:return a.exe.resolve()
            w=t/'engine'
            check('../blueprint-dec21/evidence/archive.tsv',archive/'replay.py',w)
            run('cargo','build','--quiet','--locked','--release',cwd=w/'w/fundamental/rust',e=dict(env,CARGO_TARGET_DIR=str(w/'target')))
            print('Rebuilt interpreter and matched historical archive')
            return w/'target/release/obelisk-lang'
        def core():
            if a.finite:return a.finite.resolve()
            run('bash',old/'core/build.sh',t/'finite')
            return t/'finite'
        def lean():
            return check('lean/checks.log','lean/check.py')
        def compute():
            run('cargo','test','--quiet','--release','--locked',cwd=s/'rust')
            run('cargo','build','--quiet','--release','--locked',cwd=s/'rust')
            return check('evidence/cross.log','tests/cross.py',t/'cargo/release/count27')
        h=pool.submit(historical);f=pool.submit(core);l=pool.submit(lean)
        print(check('proofs/preflight.log','proofs/preflight.py'))
        print(check('evidence/observe.log','tests/observe.py'))
        print(l.result())
        r=pool.submit(compute)
        print(check('visual/audit.log','visual/replay.py','--browser') if a.browser else run('node','visual/verify.js').decode().strip())
        exe=h.result();fin=f.result()
        print(check('../blueprint-derive/core/smoke.log',s.parent/'blueprint-derive/core/smoke.py',fin))
        print(run(sys.executable,'-B','native/replay.py',e=dict(env,OBL=str(exe),FINITE=str(fin))).decode().strip())
        print(r.result())
        print('PASS Blueprint 27')
if __name__=='__main__':main()
