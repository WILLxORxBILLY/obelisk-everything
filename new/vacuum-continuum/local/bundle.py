"""Deterministic delivery. Preserve prior inputs and all six prior studies at their relative paths."""
from pathlib import Path
import sys,zipfile,hashlib,tempfile,subprocess
base=Path(__file__).resolve().parent
pins,dest=(Path(x).resolve() for x in sys.argv[1:])
def digest(v):return hashlib.sha256(v).hexdigest()
with tempfile.TemporaryDirectory() as td:
    old=Path(td)/'descent.zip'
    subprocess.run([sys.executable,base.parent/'descent/bundle.py',pins,old],check=True,stdout=subprocess.DEVNULL)
    with zipfile.ZipFile(old) as z:
        entries={s:z.read(s) for s in z.namelist() if s not in ['MANIFEST.sha256','START.txt']}
entries['START.txt']=b'Open local/README.md and local/atlas.html. Prior studies at root, modular/, selection/, closure/, service/ and descent/.\n'
files='''README.md HANDOFF.md SOURCES.md THEOREM.md FINITE.md TIME.md READINGS.md
INPUTS.sha256 Replay.txt Atlas-check.txt Tables.lean native.py audit.py small.py tour.py plate.py
check.sh bundle.py test_atlas.py local.svg atlas.in atlas.html report.json data/graph.json'''.split()
files+=['data/'+s+'.'+t for s in ['Hits','Frame','Tour','Lag','Edges','Lost'] for t in ('obl','json')]
entries.update({'local/'+s:(base/s).read_bytes() for s in files})
assert entries['local/INPUTS.sha256']==entries['INPUTS.sha256']
entries['MANIFEST.sha256']=''.join(f'{digest(v)}  {s}\n' for s,v in sorted(entries.items())).encode()
with zipfile.ZipFile(dest,'w') as z:
    for s,v in sorted(entries.items()):
        info=zipfile.ZipInfo(s,(2027,1,2,0,0,0))
        info.create_system=3
        info.external_attr=0o100644<<16
        z.writestr(info,v,compress_type=zipfile.ZIP_DEFLATED,compresslevel=9)
print(digest(dest.read_bytes()),dest.name)
