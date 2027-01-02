"""Build the standalone 34 increment with native sources and inherited readings."""
from pathlib import Path
from zipfile import ZipFile,ZipInfo,ZIP_DEFLATED
import hashlib,subprocess as sp,sys
assert __debug__
here=Path(__file__).resolve().parent
def git(*args):return sp.check_output(['git','-C',str(here),*args])
sha=git('rev-parse','HEAD').decode().strip()
slug='new/open-exploration-20261228/finster/escape34'
url='https://github.com/WILLxORxBILLY/obelisk-everything/tree/'+sha+'/'+slug
data={}
for name in git('ls-files','.').decode().splitlines():
    raw=git('show','HEAD:'+slug+'/'+name)
    assert (here/name).read_bytes()==raw
    data['finster/escape34/'+name]=raw
old,dest=sys.argv[1:]
assert Path(old).resolve()!=Path(dest).resolve()
with open(old,'rb')as f:assert hashlib.file_digest(f,'sha256').hexdigest()=='d2a5bb88ac31d138a731ce38f8716673d9cb290c87b12380340afad98fb7dd84'
with ZipFile(old) as z:
    for p in z.namelist():
        if p not in ('START-HERE.txt','MANIFEST.sha256'):
            assert p not in data
            data[p]=z.read(p)
data['START-HERE.txt']=('34 / Reports 228–234\nRead finster/escape34/README.md and Replay.md.\nOpen finster/escape34/atlas/Population.html and finster/escape34/plates/Reserve.html and finster/escape34/contact/Contact.html locally.\n'
  'All new tests and native sources included. Older reports included for reference, their full binaries and certificates remain in the historical releases.\n'+url+'\n').encode()
data['MANIFEST.sha256']=''.join(hashlib.sha256(v).hexdigest()+'  '+k+'\n' for k,v in sorted(data.items())).encode()
with ZipFile(dest,'w') as z:
    for f,v in sorted(data.items()):
        node=ZipInfo(f)
        node.external_attr=0o100644<<16
        z.writestr(node,v,compress_type=ZIP_DEFLATED,compresslevel=6)
with ZipFile(dest) as z:
    assert len(data)==len(z.namelist()) and z.testzip() is None
    for p,b in data.items():assert z.read(p)==b
    print(len(data),'verified members including',sum(p.startswith('finster/escape34/') for p in data),'new files')
print(sha)
