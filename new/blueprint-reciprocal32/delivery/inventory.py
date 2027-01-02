"""Verify distribution against source tree, including exact archived path index."""
from pathlib import Path
from zipfile import ZipFile
from hashlib import sha256
import subprocess as sp
import sys
d=Path(__file__).resolve().parent
top=d.parents[2]
root='Obelisk-Reciprocal-32/'
with ZipFile(d/'Obelisk-Reciprocal-32.zip') as z:
    paths=z.namelist()
    assert len(paths)==len(set(paths))==1156 and z.testzip() is None
    rows=[line.split('  ',1) for line in z.read(root+'SHA256SUMS').decode().splitlines()]
    assert sorted([root+p for h,p in rows]+[root+'SHA256SUMS'])==sorted(paths)
    checks=0
    for h,p in rows:
        assert '..' not in Path(p).parts and not Path(p).is_absolute()
        data=z.read(root+p)
        assert sha256(data).hexdigest()==h,p
        if p=='README.md':continue
        source=top/p
        if source.is_file():assert source.read_bytes()==data,p
        else:assert sp.check_output(['git','show','40b85a58275272ba094c78797fd6b204e1c877b2:'+p],cwd=top)==data,p
        checks+=1
    print('Entries',len(paths),'manifest hashes',len(rows),'source matches',checks)
    print('Expanded bytes',sum(k.file_size for k in z.infolist()))
    data=(d/'Obelisk-Reciprocal-32.zip').read_bytes()
    print('Archive bytes',len(data),'SHA256',sha256(data).hexdigest())
