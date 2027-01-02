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
        def math():
            run('lean','-DwarningAsError=true','Fusion.lean',cwd=s/'lean',match='lean/Fusion.log')
            run(*py,'cuts/proof.py',match='cuts/replay.log')
            run('lean','-DwarningAsError=true','Cuts.lean',cwd=s/'cuts',match='cuts/Cuts.log')
            run(*py,'compiler/contour.py',match='generated/contours.csv')
            for test in ('contours','rail'):
                run('rustc','-C','overflow-checks=yes','--edition=2021','-O','rust/'+test+'.rs','-o',t/test)
                run(t/test,match='logs/'+test+'.log')
            run(t/'rail','--closed',match='logs/closed.log')
        def visual():
            run(*py,'atlas/control.py',*browser)
            run(*py,'atlas/check.py','--full',*browser,match='atlas/replay.log' if browser else None)
            run(*py,'atlas/cyclic.py',match='atlas/cyclic.log')
        h=pool.submit(cold);f=pool.submit(core);k=pool.submit(visual);b=pool.submit(math)
        for row in (s/'sources/index.tsv').read_text().splitlines():
            file,sha,ref,pin=row.split('\t')
            assert hashlib.sha256((s/file).read_bytes()).hexdigest()==sha
        assert hashlib.sha256((s/'raw.bin').read_bytes()).hexdigest()=='abdcfd707db656ed0541f6b6657d4fe07d382b0d7cb583be5511db1dbf6ff8d5'
        env.update(OBL=str(h.result()),FINITE=str(f.result()))
        turn=pool.submit(run,*py,'turns/check.py')
        for file in ('load','common','price','fusion','motion','native','deploy'):
            run(*py,'compiler/'+file+'.py',match='logs/'+file+'.log')
        run(*py,'-c','import sys;sys.path.insert(0,"compiler");from deploy import export;export()',match='logs/export.log')
        for folder in ['native','generated','evidence']:
            def read(x):return {f.name:f.read_bytes() for f in (x/folder).iterdir() if f.suffix!='.log' and f.name!='contours.csv'}
            left,right=read(t/'fresh'),read(s)
            assert left==right,(folder,[j for j in left.keys() | right.keys() if left.get(j)!=right.get(j)])
            print('Regenerated',folder,len(read(s)))
        b.result();k.result();turn.result()
        print('PASS Blueprint 32')
if __name__=='__main__':main()
