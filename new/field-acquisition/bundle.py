"""Deterministic uncompressed ZIP. Run in the lane directory or within the unpacked release."""
from pathlib import Path
import zipfile, hashlib
folder=Path('.')
archive=folder/'archive' if (folder/'archive').is_dir() else Path('../..')
f=Path('1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052')
parts=[f/'rust',f/'certs/dictionary.receipt.json',Path('obl-20261223/obl/obelisk-core-stand-in')]
files={str(p):p for p in folder.iterdir() if p.is_file() and p.suffix in
       {'.md','.py','.sh','.json','.txt','.lean','.in','.bin','.html','.svg','.png'} and p.name!='MANIFEST.txt'}
files.update({str(p):p for sub in ['native','synthesis-native','carry-native','zero-native','order-native','pattern-native','scale-native','dimension-native','penalty-native','temporal-native','flags-native','interleave-native','grid-native','reach-native','shared-native','late-native','overlap-native','continuous-native'] for p in Path(sub).iterdir() if p.suffix in {'.json','.obl'}})
for name in parts:
    root=archive/name
    assert root.exists()
    for p in ([root] if root.is_file() else root.rglob('*')):
        if p.is_file() and 'target' not in p.parts:
            files['archive/'+str(p.relative_to(archive))]=p
out=Path('field-acquisition.zip')
def entry(name):
    e=zipfile.ZipInfo('field-acquisition/'+name,(2027,1,2,0,0,0))
    e.create_system=3
    e.external_attr=0o100644<<16
    return e
with zipfile.ZipFile(out,'w') as z:
    lines=[]
    for name,p in sorted(files.items()):
        data=p.read_bytes()
        lines.append(hashlib.sha256(data).hexdigest()+'  '+name+'\n')
        z.writestr(entry(name),data)
    z.writestr(entry('MANIFEST.txt'),''.join(lines).encode())
with zipfile.ZipFile(out) as z:
    assert z.testzip() is None
print(hashlib.sha256(out.read_bytes()).hexdigest(),out)
