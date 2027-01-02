"""Pack committed work plus the two pinned native source trees for standalone replay."""
import sys,io,subprocess,zipfile,tarfile,hashlib
from pathlib import Path
assert __debug__
out=Path(sys.argv[1]).resolve()
def git(*args):
    return subprocess.check_output(['git','-C',str(Path(__file__).resolve().parents[2]),*args])
sources=[
 ('new/realizations/','HEAD:new/realizations'),
 ('new/internal-law/','HEAD:new/internal-law'),
 ('new/present-actor/','HEAD:new/present-actor'),
 ('new/forced-test/','HEAD:new/forced-test'),
 ('new/peer-audit/','HEAD:new/peer-audit'),
 ('new/response-law/','HEAD:new/response-law'),
 ('new/promotion-question/','HEAD:new/promotion-question'),
 ('compiler/w/fundamental/rust/','fb4005dcd47245e9395014c049f1dfdba70d6698'),
 ('compiler/obelisk-v8/rust/crates/obelisk-core/','d3fa6b7f50383c662c439463be8903eea9ac8aa5')]
sums=[]
with zipfile.ZipFile(out,'x',compression=zipfile.ZIP_DEFLATED) as z:
    def add(name,data):
        z.writestr('Obelisk-realizations/'+name,data)
        sums.append(hashlib.sha256(data).hexdigest()+'  '+name+'\n')
    for directory,tree in sources:
        with tarfile.open(fileobj=io.BytesIO(git('archive',tree))) as archive:
            for member in archive:
                if not member.isfile():continue
                assert '..' not in Path(member.name).parts and not member.name.startswith('/')
                add(directory+member.name,archive.extractfile(member).read())
    add('COMMIT',git('rev-parse','HEAD'))
    z.writestr('Obelisk-realizations/BUNDLE.sha256',''.join(sums))
print(out)
