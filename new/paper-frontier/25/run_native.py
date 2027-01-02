"""Use the same pinned, isolated build and certificate check as the 21 runner."""
from pathlib import Path
import os,sys,tempfile
here=Path(__file__).resolve().parent
sys.path.insert(0,str(here.parent))
import replay
os.chdir(here)
with tempfile.TemporaryDirectory(dir=os.getenv('TMPDIR'))as tmp:
 replay.run(Path(tmp).resolve(),'Circuit',12)
