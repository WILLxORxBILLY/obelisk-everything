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
        def archive_proofs():
            return [check('archive/replay.log','archive/replay.py'),check('archive/slice.log','archive/slice.py')]
        def compute():
            run('cargo','test','--quiet','--release','--locked',cwd=s/'rust')
            run('cargo','build','--quiet','--release','--locked',cwd=s/'rust')
            return check('evidence/cross.log','tests/cross.py',t/'cargo/release/incidence28')
        run('sha256sum','--quiet','-c','pins.sha256')
        h=pool.submit(historical);f=pool.submit(core);l=pool.submit(archive_proofs)
        r=pool.submit(compute)
        print(run(sys.executable,'-B','lean/check.py').decode().strip())
        print(check('visual/audit.log','visual/replay.py','--browser') if a.browser else run(sys.executable,'-B','visual/replay.py').decode().strip())
        print(check('visual/wire.log','visual/wire_check.py'))
        print(check("visual/switch.log","visual/route.py","--browser") if a.browser else run(sys.executable,"-B","visual/route.py").decode().strip())
        print(*l.result(),sep='\n')
        exe=h.result();fin=f.result()
        print(check('../blueprint-derive/core/smoke.log',s.parent/'blueprint-derive/core/smoke.py',fin))
        print(r.result())
        dest=t/'fresh'
        fresh=dict(env,OBL=str(exe),FINITE=str(fin),DEST=str(dest))
        for script,log in [('compiler/discover.py','discover.log'),('tests/acquire.py','acquire.log')]:
            b=run(sys.executable,'-B',script,e=fresh)
            assert b==(s/'evidence'/log).read_bytes(),log
            (dest/'evidence'/log).write_bytes(b)
            print('Matched',script,b.decode().splitlines()[-1])
        for sub in ['native','evidence']:
            for f in (dest/sub).iterdir():
                assert f.read_bytes()==(s/sub/f.name).read_bytes(),f.name
            assert {f.name for f in (dest/sub).iterdir()}=={f.name for f in (s/sub).iterdir() if f.name!='cross.log'}
            print('Byte match',sub,len(list((dest/sub).iterdir())))
        assert run(sys.executable,'-B','tests/packets.py',e=fresh)==(s/'tests/packets.log').read_bytes()
        print('Byte match tests/packets.log')
        print('PASS Blueprint 28')
if __name__=='__main__':main()
