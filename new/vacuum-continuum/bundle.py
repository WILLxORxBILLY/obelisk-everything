"""Build a deterministic standalone delivery from a verified staged tree."""
import hashlib,sys,zipfile
from pathlib import Path
base=Path(__file__).resolve().parent
pins,dest=map(Path,sys.argv[1:])
files="""README.md HANDOFF.md SOURCES.md CROSSINGS.md PHYSICS.md LEDGERS.md
atlas.html defect.svg calibration.svg plates.py test_atlas.py
Cut.lean verify.py audit.py check.sh stage.sh INPUTS.sha256 Replay.txt
Atlas-check.txt bundle.py data/Broken.json data/Broken.obl data/Sweep.json data/Sweep.obl""".split()
entries={s:(base/s).read_bytes() for s in files}
def digest(v):return hashlib.sha256(v).hexdigest()
for row in entries["INPUTS.sha256"].decode().splitlines():
    sha,s=row.split()
    content=(pins/s).read_bytes()
    if digest(content)!=sha: raise ValueError(s)
    entries["inputs/"+s.removeprefix("./")]=content
entries["MANIFEST.sha256"]=''.join(f"{digest(v)}  {s}\n" for s,v in sorted(entries.items())).encode()
with zipfile.ZipFile(dest,'w') as z:
    for s,v in sorted(entries.items()):
        info=zipfile.ZipInfo(s,(2027,1,2,0,0,0))
        info.create_system=3
        info.external_attr=0o100644<<16
        z.writestr(info,v,compress_type=zipfile.ZIP_DEFLATED,compresslevel=9)
print(digest(dest.read_bytes()),dest.name)
