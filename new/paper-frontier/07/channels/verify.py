"""Run from this folder, with LEAN36 and the parent cargo environment."""
import os, hashlib, sys, runpy, subprocess as sp
from pathlib import Path
from tempfile import TemporaryDirectory
assert __debug__
here=Path(__file__).resolve().parent
os.chdir(here)
assert sp.check_output([sys.executable,'-I','exact.py'])==Path('exact.json').read_bytes()
lean=os.environ['LEAN36']
assert '4.36.0' in sp.check_output([lean,'--version']).decode()
src='531d20f7fb660a8cfdeba99df274367bb9621eba:obl-20261223/checks/ManyQuestions.lean'
data=sp.check_output(['git','show',src])
assert hashlib.sha256(data).hexdigest()=='628de4b4096621e3ac8f104c01caebc2fa37822a9c7ccd32805a03b3a983584a'
with TemporaryDirectory() as d:
    Path(d,'ManyQuestions.lean').write_bytes(data)
    env=dict(os.environ,LEAN_PATH=d)
    for name,folder,opts in [('ManyQuestions',d,['-o','ManyQuestions.olean']),('Twirl',here,[])]:
        out=sp.check_output([lean,'-DwarningAsError=true',*opts,name+'.lean'],cwd=folder,env=env)
        assert b'sorryAx' not in out
        if name=='Twirl':assert out==Path('Twirl.log').read_bytes()
    print('Exact arithmetic and G=E on real mixtures, both minimax lower inequalities passed.',flush=True)
with TemporaryDirectory() as d:
    replay=runpy.run_path(str(here.parents[1]/'replay.py'))
    os.chdir(here)
    replay['run'](Path(d).resolve(),'Sectors',5)
