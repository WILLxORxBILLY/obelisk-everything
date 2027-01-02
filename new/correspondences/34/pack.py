from pathlib import Path
from zipfile import ZipFile,ZipInfo,ZIP_DEFLATED
from hashlib import sha256
import os
os.chdir(Path(__file__).resolve().parent)
def manifest(files):
    return ''.join(sha256(p.read_bytes()).hexdigest()+'  '+p.name+'\n' for p in files)
files=sorted(p for p in Path().iterdir()if p.is_file()and p.name!='SHA256SUMS')
m=Path('SHA256SUMS')
m.write_text(manifest(files))
p=Path('release/Obelisk-Correspondences-34.zip')
p.parent.mkdir(exist_ok=True)
with ZipFile(p,'w') as z:
    for f in files+[m]:
        info=ZipInfo('Obelisk-34/'+f.name,date_time=(2027,1,1,0,0,0))
        info.external_attr=0o100644<<16
        z.writestr(info,f.read_bytes(),compress_type=ZIP_DEFLATED,compresslevel=9)
(p.parent/'SHA256SUMS').write_text(manifest([p]))
print(len(files),'payload files',manifest([p]))
