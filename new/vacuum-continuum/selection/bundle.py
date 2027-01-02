"""Deterministic delivery. Preserve prior inputs and both prior studies at their relative paths."""
from pathlib import Path
import sys,zipfile,hashlib,tempfile,subprocess
base=Path(__file__).resolve().parent
pins,dest=(Path(x).resolve() for x in sys.argv[1:])
def digest(v):return hashlib.sha256(v).hexdigest()
with tempfile.TemporaryDirectory() as td:
    old=Path(td)/'interval.zip'
    subprocess.run([sys.executable,base.parent/'modular/bundle.py',pins,old],check=True,stdout=subprocess.DEVNULL)
    with zipfile.ZipFile(old) as z:
        entries={s:z.read(s) for s in z.namelist() if s not in ['MANIFEST.sha256','START.txt']}
entries['START.txt']=b'Open selection/README.md and selection/atlas.html for the charge and vacuum results. The first study is at the root. The interval study is in modular/.\n'
files="""README.md HANDOFF.md SOURCES.md CHARGE.md VACUUM.md READOUT.md PASSIVITY.md
INPUTS.sha256 Replay.txt Atlas-check.txt Diamond.lean native.py audit.py plate.py
check.sh bundle.py test_atlas.py sea.svg atlas.in atlas.html data/counts.json
data/receipts.json data/Diamond.obl data/Diamond.json data/Witness.obl data/Witness.json
data/Reversed.obl data/Reversed.json data/Turns.obl data/Turns.json""".split()
entries.update({'selection/'+s:(base/s).read_bytes() for s in files})
assert entries['selection/INPUTS.sha256']==entries['INPUTS.sha256']
entries['MANIFEST.sha256']=''.join(f'{digest(v)}  {s}\n' for s,v in sorted(entries.items())).encode()
with zipfile.ZipFile(dest,'w') as z:
    for s,v in sorted(entries.items()):
        info=zipfile.ZipInfo(s,(2027,1,2,0,0,0))
        info.create_system=3
        info.external_attr=0o100644<<16
        z.writestr(info,v,compress_type=zipfile.ZIP_DEFLATED,compresslevel=9)
print(digest(dest.read_bytes()),dest.name)
