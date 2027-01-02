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
        def compile(name):
            run("rustc","--edition=2021","-O","-C","overflow-checks=yes","rust/"+name+".rs","-o",t/name)
        def origin():
            run(*py,'compiler/demand.py',match='logs/demand.log')
            z=t/'fresh/generated'
            assert (z/'derived.bin').read_bytes()==(s.parent/'blueprint-reciprocal32/raw.bin').read_bytes()
            print('All 65536 bytes match independent Blueprint 32 input')
            v=sp.run([t/'sender',z/'derived.bin'],capture_output=True,check=True)
            assert v.stderr==(s/'logs/sender.log').read_bytes()
            (z/'sender.json').write_bytes(v.stdout)
            run(*py,'compiler/kit.py',match='logs/kit.log')
        def stable():
            run(*py,'linear/check.py')
            run(*py,'linear/runnative.py')
        run('sha256sum','--quiet','-c','pins.sha256')
        h=pool.submit(cold);f=pool.submit(core)
        compile("sender");compile("play")
        env.update(OBL=str(h.result()),FINITE=str(f.result()),DEMAND33=str(t/'fresh/generated/derived.bin'))
        k=pool.submit(run,*py,'context/check.py')
        b=pool.submit(run,*py,'parity/check.py',match='parity/replay.log')
        origin();b.result();k.result()
        p=pool.submit(stable)
        r=pool.submit(run,*py,'compiler/packet.py',match='logs/packet.log')
        run(*py,'compiler/reference.py')
        run(*py,'compiler/execute.py',match='logs/execute.log')
        r.result();p.result()
        run(*py,"compiler/reuse.py",match="logs/reuse.log")
        run(*py,"compiler/ingress.py",match="logs/ingress.log")
        run("lean","lean/Lift.lean")
        run(t/'play',t/'fresh/generated',match='logs/play.log')
        for folder in ['native','generated','evidence']:
            def read(x):return {f.name:f.read_bytes() for f in (x/folder).iterdir()}
            l,v=read(t/'fresh'),read(s)
            assert l==v,(folder,[f for f in l.keys()|v.keys() if l.get(f)!=v.get(f)])
            print('Regenerated',folder,len(v))
        run(*py,"atlas/check.py",*browser)
        print('PASS Blueprint 33')
if __name__=='__main__':main()
