"""All compiler runs and tests operate on temporary outputs. No remote resources required after toolchain setup."""
import argparse,hashlib,os,sys,subprocess as sp,tempfile
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path
s=Path(__file__).resolve().parent
py=[sys.executable,'-B']
def main():
    if not __debug__:raise ValueError('Python assertions must be enabled')
    ap=argparse.ArgumentParser()
    ap.add_argument('--exe',type=Path)
    ap.add_argument('--finite',type=Path)
    ap.add_argument('--browser',action='store_true')
    ap.add_argument('--history',action='store_true')
    a=ap.parse_args()
    with tempfile.TemporaryDirectory() as d,ThreadPoolExecutor(3) as pool:
        d=Path(d).resolve()
        env=dict(os.environ,DEST=str(d),GUARD=str(d/'guard'),PYTHONDONTWRITEBYTECODE='1')
        def run(*args,cwd=s):return sp.check_output(args,cwd=cwd,env=env)
        def check(file,*args,cwd=s):
            v=run(*py,*args,cwd=cwd);expected=(s/file).read_bytes()
            if v!=expected:raise ValueError((file,v[-650:]))
            return 'Matched '+file
        def diff(x,y):
            def entries(t):return {p.relative_to(t) for p in t.rglob('*') if p.is_file()}
            assert entries(x)==entries(y),(entries(x)^entries(y))
            for k in sorted(entries(x)):assert (x/k).read_bytes()==(y/k).read_bytes(),k
        def checkvis():
            if a.browser:return check('visual/audit.log','visual/check.py','--browser')
            assert (s/'visual/audit.log').read_bytes().startswith(run(*py,'visual/check.py'))
            return 'Matched Node visual checks'
        run('sha256sum','-c','--quiet','pins.sha256')
        run('sha256sum','-c','--quiet','source.sha256',cwd=s/'core')
        run('sha256sum','-c','--quiet','UPSTREAM.sha256',cwd=s.parent/'blueprint-derive/core')
        f=a.finite.resolve() if a.finite else d/'finite'
        if not a.finite:build=pool.submit(run,'bash','core/build.sh',f)
        formal=pool.submit(check,'lean/checks.log','lean/replay.py')
        peers=pool.submit(check,'evidence/peers.log','tests/peers.py')
        if not a.exe:
            engine=d/'engine'
            print(check('../blueprint-dec21/evidence/archive.tsv','../blueprint-dec21/replay.py',engine))
            sp.run(['cargo','build','--quiet','--release','--locked'],cwd=engine/'w/fundamental/rust',
                        env=dict(env,CARGO_TARGET_DIR=str(engine/'target')),check=True)
            exe=engine/'target/release/obelisk-lang'
        else:exe=a.exe.resolve()
        if not a.finite:build.result()
        env.update(FINITE=str(f),OBL=str(exe))
        print(check('../blueprint-derive/core/smoke.log','../blueprint-derive/core/smoke.py',f))
        print(peers.result())
        print(check('guard/log.txt','guard/build.py','--out',d/'guard'))
        diff(s/'guard/run',d/'guard')
        print(check('evidence/compose.log','compiler/synthesize.py'))
        print(check('evidence/emit.log','compiler/emit.py'))
        diff(s/'generated',d/'generated');diff(s/'native',d/'native')
        assert (s/'evidence/compose.json').read_bytes()==(d/'evidence/compose.json').read_bytes()
        print(formal.result())
        atlas=pool.submit(checkvis)
        blind=pool.submit(check,'evidence/blind.log','tests/blind.py')
        families=pool.submit(check,'evidence/families.log','tests/families.py')
        print(check('evidence/joins.jsonl','compiler/join.py'))
        print(check('evidence/strips.log','tests/strips.py'))
        print(check('evidence/work.log','tests/work.py'))
        print(check('evidence/sweep.log','tests/sweep.py'))
        print(check("visual/threshold.svg","compiler/threshold.py"))
        print(blind.result())
        print(check('evidence/fixture.log','tests/fixture.py'))
        assert (s/'evidence/addresses.json').read_bytes()==(d/'evidence/addresses.json').read_bytes()
        print(families.result(),atlas.result(),sep='\n')
        if a.history:
            for item in ['blueprint-derive','blueprint-transfer']:
                folder=s.parent/item
                clean=dict(env);clean.pop('DEST');clean.pop('GUARD')
                v=sp.check_output([*py,'replay.py','--exe',str(exe),'--browser'],env=clean,cwd=folder)
                assert v==(s/('evidence/'+item+'.log')).read_bytes()
                print('Matched full archived',item)
        print('PASS regenerated symbolic compiler, native, Rust, Lean, signed-count and domain controls')
if __name__=='__main__':main()
