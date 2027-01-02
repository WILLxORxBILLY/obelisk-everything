"""Pack committed work plus the two pinned native source trees for standalone replay."""
import sys,io,subprocess,zipfile,tarfile,hashlib
from pathlib import Path
assert __debug__
out=Path(sys.argv[1]).resolve()
def git(*args):
    return subprocess.check_output(['git','-C',str(Path(__file__).resolve().parents[2]),*args])
sources=[
 ('new/whole-change/','HEAD:new/whole-change'),
 ('new/elementary-occurrence/','HEAD:new/elementary-occurrence'),
 ('new/encounter-boundary/','HEAD:new/encounter-boundary'),
 ('new/one-encounter/','HEAD:new/one-encounter'),
 ('new/common-chart/','HEAD:new/common-chart'),
 ('new/cascade-price/','HEAD:new/cascade-price'),
 ('new/future-descent/','HEAD:new/future-descent'),
 ('new/full-reuse/','HEAD:new/full-reuse'),
 ('new/turn-closure/','HEAD:new/turn-closure'),
 ('new/forced-joins/','HEAD:new/forced-joins'),
 ('new/cold-start/','HEAD:new/cold-start'),
 ('new/continuation/','HEAD:new/continuation'),
 ('new/source-continuity/','HEAD:new/source-continuity'),
 ('new/shared-evidence/','HEAD:new/shared-evidence'),
 ('compiler/w/fundamental/rust/','fb4005dcd47245e9395014c049f1dfdba70d6698'),
 ('compiler/obelisk-v8/rust/crates/obelisk-core/','d3fa6b7f50383c662c439463be8903eea9ac8aa5')]
sums=[]
with zipfile.ZipFile(out,'x',compression=zipfile.ZIP_DEFLATED) as z:
    def add(name,data):
        z.writestr('Obelisk-whole-change/'+name,data)
        sums.append(hashlib.sha256(data).hexdigest()+'  '+name+'\n')
    for directory,tree in sources:
        with tarfile.open(fileobj=io.BytesIO(git('archive',tree))) as archive:
            for member in archive:
                if not member.isfile():continue
                assert '..' not in Path(member.name).parts and not member.name.startswith('/')
                add(directory+member.name,archive.extractfile(member).read())
    add('COMMIT',git('rev-parse','HEAD'))
    z.writestr('Obelisk-whole-change/BUNDLE.sha256',''.join(sums))
print(out)
