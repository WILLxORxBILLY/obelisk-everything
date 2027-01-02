"""Integrated offline replay. Toolchains and cached locked crates required."""
import hashlib,json,argparse,os,sys,subprocess as sp,tempfile
from pathlib import Path
from concurrent.futures import ThreadPoolExecutor
s=Path(__file__).resolve().parent
archive=s.parent/'blueprint-dec21'
def main():
    if not __debug__:raise ValueError("Do not disable assertions")
    digests=json.loads((s/'../blueprint-reuse29/pins/register.json').read_text())
    for name in [f'D{k}' for k in range(1,8)]+[f'F{k}' for k in range(1,23)]:
        path=s/('../blueprint-reuse29/pins' if name[0]=='D' else '../blueprint-transfer/pins/spec')/(name+'.md')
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
            if match or v.strip():print('Matched',match or v.decode().strip().split('\n')[-1],flush=True)
        def cold():
            if a.exe:return a.exe.resolve()
            w=t/'engine'
            run(*py,archive/'replay.py',w,match='../blueprint-reuse29/lineage/archive.tsv')
            run('cargo','build','--quiet','--locked','--release',cwd=w/'w/fundamental/rust')
            return t/'cargo/release/obelisk-lang'
        def core():
            if a.finite:return a.finite.resolve()
            run('bash',s.parent/'blueprint-symbolic/core/build.sh',t/'finite')
            return t/'finite'
        run('sha256sum','--quiet','-c','pins.sha256')
        g=pool.submit(cold);w=pool.submit(core)
        def rust(src,log):
            path=t/Path(src).stem
            run('rustc','--edition=2021','-O','-C','overflow-checks=yes',src,'-o',path)
            run(path,match=log)
        def lean():
            for src,log in [('lean/Gate','lean/Gate'),('lean/Rank','lean/rank'),('graph/Live','graph/live'),('relay/Detector','relay/detector')]:
                run('lean',src+'.lean',match=log+'.log')
        def both():
            rust('rust/law.rs','logs/rust.log')
            rust('relay/relay.rs','relay/rust.log')
        b=pool.submit(both);q=pool.submit(lean)
        b.result();q.result()
        env.update(OBL=str(g.result()),FINITE=str(w.result()))
        for f,log in [('graph/check','graph/replay'),('relay/check','relay/check'),('synthesize','logs/synth'),('width','logs/width')]:
            run(*py,f+'.py',match=log+'.log')
        for folder in ('native','generated','evidence'):
            def tree(base):return {f.name:f.read_bytes() for f in (base/folder).iterdir()}
            X,Y=tree(t/'fresh'),tree(s)
            assert X==Y,[f for f in X.keys()|Y.keys() if X.get(f)!=Y.get(f)]
            print('Regenerated',folder,len(X))
        run(*py,'atlas/figures.py')
        run(*py,'atlas/check.py',*browser)
        print('PASS Blueprint 37')
if __name__=='__main__':main()
