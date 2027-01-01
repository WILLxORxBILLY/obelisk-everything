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
            run(*py,'two/check.py',match='two/replay.log')
            run(*py,'two/LowerParity.py',match='two/lower.log')
            run(*py,'two/canonical.py',match='two/canonical.log')
            for file in ["volume","pins"]:run(*py,"two/"+file+".py",match="two/"+file+".log")
            run(*py,"two/exhibit.py")
            run(*py,'pairs/check.py')
            run(*py,'four/find.py',match='four/replay.log')
            run(*py,'four/pitch.py','--test',match='four/pitch.log')
        def check():
            run(*py,'lean/check.py')
            run(*py,'atlas/check.py',*browser,match='atlas/replay.log' if browser else None)
        h=pool.submit(cold);f=pool.submit(core);k=pool.submit(check);b=pool.submit(math)
        for file in ['sweep','strict']:run(*py,'compiler/'+file+'.py','--test',match='compiler/'+file+'.log')
        run('cargo','test','--quiet','--locked','--release',cwd=s/'rust')
        run('cargo','build','--quiet','--locked','--release',cwd=s/'rust')
        env.update(OBL=str(h.result()),FINITE=str(f.result()))
        for file,log in [('issue','native'),('fused','fused'),('emit','emit'),('barrier','barrier')]:
            run(*py,'compiler/'+file+'.py',*(['--test'] if file in ['emit','barrier'] else []),match='evidence/'+log+'.log')
        run(*py,"two/lower.py",t/"cargo/release/sweep31",match="two/lower-native.log")
        run(*py,'checks/cross.py',t/'cargo/release/sweep31',match='checks/cross.log')
        for folder in ['native','generated','evidence']:
            def read(x):return {f.name:f.read_bytes() for f in (x/folder).iterdir() if f.suffix!='.log'}
            assert read(t/'fresh')==read(s),folder
            print('Regenerated',folder,len(read(s)))
        b.result();k.result()
        print('PASS Blueprint 31')
if __name__=='__main__':main()
