"""Deterministic delivery. Preserve prior inputs and all three prior studies at their relative paths."""
from pathlib import Path
import sys,zipfile,hashlib,tempfile,subprocess
base=Path(__file__).resolve().parent
pins,dest=(Path(x).resolve() for x in sys.argv[1:])
def digest(v):return hashlib.sha256(v).hexdigest()
with tempfile.TemporaryDirectory() as td:
    old=Path(td)/'selection.zip'
    subprocess.run([sys.executable,base.parent/'selection/bundle.py',pins,old],check=True,stdout=subprocess.DEVNULL)
    with zipfile.ZipFile(old) as z:
        entries={s:z.read(s) for s in z.namelist() if s not in ['MANIFEST.sha256','START.txt']}
entries['START.txt']=b'Open closure/README.md and closure/atlas.html for the terminal disputes, transport and hit prices. Earlier studies are at the root, modular/ and selection/.\n'
files='''README.md HANDOFF.md SOURCES.md TWO.md FORCE.md PRICE.md CALIBRATION.md CUT.md
INPUTS.sha256 Replay.txt Atlas-check.txt Record.lean Order.obl native.py audit.py search.py plate.py
check.sh bundle.py test_atlas.py closure.svg atlas.in atlas.html report.json data/bank.json'''.split()
files+=['data/'+s+'.'+t for s in ['Dropped','Fork','Original','Prices','Terminal','Transitions'] for t in ('obl','json')]
entries.update({'closure/'+s:(base/s).read_bytes() for s in files})
assert entries['closure/INPUTS.sha256']==entries['INPUTS.sha256']
entries['MANIFEST.sha256']=''.join(f'{digest(v)}  {s}\n' for s,v in sorted(entries.items())).encode()
with zipfile.ZipFile(dest,'w') as z:
    for s,v in sorted(entries.items()):
        info=zipfile.ZipInfo(s,(2027,1,2,0,0,0))
        info.create_system=3
        info.external_attr=0o100644<<16
        z.writestr(info,v,compress_type=zipfile.ZIP_DEFLATED,compresslevel=9)
print(digest(dest.read_bytes()),dest.name)
