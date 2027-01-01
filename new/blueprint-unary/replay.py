"""Run with OBL and FINITE pointing at the two pinned executables, or use ../blueprint-reuse29/replay.py."""
import os,sys,tempfile,subprocess as sp
from pathlib import Path
here=Path(__file__).resolve().parent
assert __debug__
with tempfile.TemporaryDirectory() as w:
    d=Path(w)
    env=dict(os.environ,PYTHONDONTWRITEBYTECODE='1',CARGO_TARGET_DIR=str(d/'cargo'))
    def run(*xs,match=None,cwd=here):
        b=sp.check_output(xs,cwd=cwd,env=env)
        if match:assert b==(here/match).read_bytes(),match
        print(match or b.decode().strip().split('\n')[-1])
    for x in ('lean','contrast'):
        run(sys.executable,'-B',x+'/check.py')
    run(sys.executable,'-B','visual/test.py',*sys.argv[1:])
    for task in ['test','build']:
        run('cargo',task,'--quiet','--release','--locked',cwd=here/'rust')
    run(d/'cargo/release/unary29','panel',match='rust/panel.log')
    run('cargo','build','--quiet','--locked','--release',cwd=here.parent/'blueprint-count/rust')
    dest=d/'work'
    run(sys.executable,'-B','tests/oracle.py',d/'cargo/release/count27',dest/'evidence',match='tests/oracle.log')
    run(sys.executable,'-B','compiler/native29.py','--out',dest,match='native.log')
    for name in ['native','evidence','generated']:
        def read(p):return {f.name:f.read_bytes() for f in (p/name).iterdir()}
        assert read(dest)==read(here),name
        print('Regenerated',name,len(read(dest)))
    print('PASS Blueprint 29')
