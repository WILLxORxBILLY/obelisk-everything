"""Build the standalone 29 increment with native sources and inherited readings."""
from pathlib import Path
from zipfile import ZipFile,ZipInfo,ZIP_DEFLATED
import hashlib,subprocess as sp,sys
assert __debug__
here=Path(__file__).resolve().parent
def git(*args):return sp.check_output(['git','-C',str(here),*args])
sha=git('rev-parse','HEAD').decode().strip()
slug='new/open-exploration-20261228/finster/recovery29'
url='https://github.com/WILLxORxBILLY/obelisk-everything/tree/'+sha+'/'+slug
data={}
for name in git('ls-files','.').decode().splitlines():
    raw=git('show','HEAD:'+slug+'/'+name)
    assert (here/name).read_bytes()==raw
    data['finster/recovery29/'+name]=raw
old,dest=sys.argv[1:]
assert Path(old).resolve()!=Path(dest).resolve()
with open(old,'rb')as f:assert hashlib.file_digest(f,'sha256').hexdigest()=='4e3250ec044ed2d1128274b95d6c488a45e5a5890f4e012be910911cc5c1ecab'
with ZipFile(old) as z:
    for p in z.namelist():
        if p not in ('START-HERE.txt','MANIFEST.sha256'):
            assert p not in data
            data[p]=z.read(p)
data['START-HERE.txt']=('29 / Reports 191–197\nRead finster/recovery29/README.md and Replay.md.\nOpen finster/recovery29/atlas/Recovery.html locally.\n'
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
    print(len(data),'verified members including',sum(p.startswith('finster/recovery29/') for p in data),'new files')
print(sha)
