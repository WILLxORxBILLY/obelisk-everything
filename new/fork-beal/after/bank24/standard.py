"""Run the original study replay with only its Git object location redirected."""
from pathlib import Path
import sys,tempfile,os,importlib.util
f=Path('../../standard/replay.py').resolve()
spec=importlib.util.spec_from_file_location('earlier_replay',f)
module=importlib.util.module_from_spec(spec)
spec.loader.exec_module(module)
module.REPO=Path(sys.argv[1]).resolve()
os.environ.pop('REPLAY_CACHE',None)
with tempfile.TemporaryDirectory(prefix="obelisk-standard-") as tmp:
    module.replay(Path(sys.argv[2]).resolve(),Path(tmp))
