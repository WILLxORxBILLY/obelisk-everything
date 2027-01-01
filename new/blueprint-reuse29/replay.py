"""Integrated offline replay. Toolchains and cached locked crates required."""
import hashlib,json,argparse,os,sys,subprocess as sp,tempfile
from pathlib import Path
from concurrent.futures import ThreadPoolExecutor
s=Path(__file__).resolve().parent
archive=s.parent/'blueprint-dec21'
def main():
    if not __debug__:raise ValueError("Do not disable assertions")
    digests=json.loads((s/'pins/register.json').read_text())
    for name in [f'D{k}' for k in range(1,8)]+[f'F{k}' for k in range(1,23)]:
        path=s/('pins' if name[0]=='D' else '../blueprint-transfer/pins/spec')/(name+'.md')
        assert hashlib.sha256(path.read_bytes()).hexdigest()==digests[name]['sha']
    p=argparse.ArgumentParser()
    p.add_argument('--exe',type=Path);p.add_argument('--finite',type=Path);p.add_argument('--browser',action='store_true')
    a=p.parse_args();py=[sys.executable,'-B'];browser=['--browser'] if a.browser else []
    with tempfile.TemporaryDirectory() as d, ThreadPoolExecutor(4) as pool:
        t=Path(d)
        env=dict(os.environ,PYTHONDONTWRITEBYTECODE='1',CARGO_TARGET_DIR=str(t/'cargo'),DEST=str(t/'fresh'))
        def run(*args,match=None,cwd=s):
            v=sp.check_output(args,cwd=cwd,env=env.copy())
            if match:assert (s/match).read_bytes()==v,(match,v[-500:])
            print('Matched',match or v.decode().strip().split('\n')[-1],flush=True)
        def cold():
            if a.exe:return a.exe.resolve()
            w=t/'engine'
            run(*py,archive/'replay.py',w,match='lineage/archive.tsv')
            run('cargo','build','--quiet','--locked','--release',cwd=w/'w/fundamental/rust')
            run(*py,archive/'verify_native.py',w,match='lineage/adapted.log')
            return t/'cargo/release/obelisk-lang'
        def core():
            if a.finite:return a.finite.resolve()
            run('bash',s.parent/'blueprint-symbolic/core/build.sh',t/'finite')
            return t/'finite'
        def check():
            run(*py,'lean/check.py')
            run('lean','Gate.lean',cwd=s/'compiler',match='compiler/Gate.log')
            run(*py,'visual/replay.py',*browser,match='visual/browser.log' if browser else None)
        def census():
            run('sha256sum','--quiet','-c','SHA256SUMS',cwd=s/'lineage')
            run(*py,'lineage/check.py','--all',match='lineage/checked.log')
        h=pool.submit(cold);f=pool.submit(core);k=pool.submit(check);b=pool.submit(census)
        for file,log in [('rust/check','rust/replay'),('wiring/replay','wiring/replay'),('compiler/fixtures','compiler/fixtures'),('compiler/shared','compiler/shared')]:
            run(*py,file+'.py',match=log+'.log')
        k.result();b.result()
        assert sp.check_output([*py,'compiler/run.py'],cwd=s,env=env,input=(s/'compiler/queries.jsonl').read_bytes())==(s/'compiler/answers.jsonl').read_bytes()
        env.update(OBL=str(h.result()),FINITE=str(f.result()))
        r=pool.submit(run,*py,'../blueprint-unary/replay.py',*browser)
        for file in ['native','codec','gate']:
            run(*py,'compiler/'+file+'.py',match='compiler/'+file+'.log')
        for folder in ['native','evidence']:
            def read(x):return {f.name:f.read_bytes() for f in (x/folder).iterdir()}
            assert read(t/'fresh')==read(s),folder
            print('Regenerated',folder,len(read(s)))
        r.result()
        print('PASS Blueprints 29 and 30')
if __name__=='__main__':main()
