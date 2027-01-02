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
        old=s.parent/'blueprint-demand33'
        run('sha256sum','--quiet','-c','pins.sha256')
        h=pool.submit(cold);f=pool.submit(core)
        for name,src in [('sender',old),('sweep',s),('allocation',s)]:
            run('rustc','--edition=2021','-O','-C','overflow-checks=yes',src/f'rust/{name}.rs','-o',t/name)
        env.update(OBL=str(h.result()),FINITE=str(f.result()),TARGET34=str(t/'run'))
        run(*py,old/'compiler/demand.py',match='../blueprint-demand33/logs/demand.log',cwd=old)
        z=t/'fresh/generated'
        assert (z/'derived.bin').read_bytes()==(s.parent/'blueprint-reciprocal32/raw.bin').read_bytes()
        v=sp.run([t/'sender',z/'derived.bin'],capture_output=True,check=True)
        assert v.stderr==(old/'logs/sender.log').read_bytes()
        (z/'sender.json').write_bytes(v.stdout)
        for item in z.iterdir():assert item.read_bytes()==(old/'generated'/item.name).read_bytes(),item
        print('Regenerated grammar, key graph, circuit, sender, all 65536 bytes')
        env.pop('DEST')
        env.update(DEMAND33=str(z/'derived.bin'),D33=str(z))
        jobs=[pool.submit(run,*py,x+'/check.py',match=x+'/replay.log') for x in ['parity','fixed']]
        for name in ('bridge','acquire','windows','system','driver','allocation'):
            run(*py,name+'.py',match='logs/'+name+'.log')
        for folder in ['native','generated','tapes']:
            def read(x):return {f.name:f.read_bytes() for f in (x/folder).iterdir()}
            l,v=read(t/'run'),read(s)
            assert l==v,(folder,[f for f in l.keys()|v.keys() if l.get(f)!=v.get(f)])
            print('Regenerated',folder,len(v))
        run(t/'sweep',t/'run',match='logs/rust.log')
        run(t/'allocation',t/'run',match='logs/allocate.log')
        for job in jobs:job.result()
        run(*py,'atlas/check.py',*browser)
        run(*py,"group/check.py",*browser)
        run(*py,'bound.py',match='logs/bound.log')
        run('lean','lean/Contact.lean',match='logs/lean.log')
        print('PASS Blueprint 34')
if __name__=='__main__':main()
