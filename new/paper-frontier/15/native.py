"""Pinned CP13 build recipe, default certificate reductions."""
from pathlib import Path
import subprocess as sp,os,sys,tempfile
here=Path(__file__).resolve().parent
sys.path.insert(0,str(here.parent))
import replay
os.chdir(here)
assert __debug__
with tempfile.TemporaryDirectory(dir=os.getenv('TMPDIR',here)) as d:
    replay.run(Path(d).resolve(),'Search',56)
    core=str(Path(d).resolve()/'core')
    sp.run(['bash','core.sh',core],check=True)
    env=dict(os.environ,CORE15=core,OBL=str(Path(d).resolve()/'target/debug/obelisk-lang'))
    assert sp.check_output([sys.executable,'-I','find.py'],env=env)==Path('find.json').read_bytes()
    print('Swift finite search with native comparisons and witnesses reproduced.')
