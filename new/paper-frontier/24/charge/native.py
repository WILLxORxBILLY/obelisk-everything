"""Pinned CP13 build recipe, default certificate reductions."""
from pathlib import Path
import subprocess as sp,os,sys,tempfile
here=Path(__file__).resolve().parent
sys.path.insert(0,str(here.parent.parent))
import replay
os.chdir(here)
assert __debug__
with tempfile.TemporaryDirectory(dir=os.getenv('TMPDIR',here)) as d:
    replay.run(Path(d).resolve(),'Charge',32)
