"""Rebuild the archive from the previous release plus this pinned increment.

Usage in a Git checkout at the release commit
    python3 -B bundle.py path/to/23-Audit.zip path/to/24-Audit.zip
"""
from pathlib import Path
from zipfile import ZipFile,ZipInfo,ZIP_DEFLATED
import hashlib,subprocess as sp,sys
assert __debug__
here=Path(__file__).resolve().parent
def git(*args):return sp.check_output(['git','-C',str(here),*args])
def files(*args):return git(*args).decode().splitlines()
sha=git('rev-parse','HEAD').decode().strip()
slug='new/open-exploration-20261228/finster/frontier24'
url='https://github.com/WILLxORxBILLY/obelisk-everything/tree/'+sha+'/'+slug
extra={}
for name in files('ls-files','.'):
 data=git('show','HEAD:'+slug+'/'+name)
 assert (here/name).read_bytes()==data
 extra['finster/frontier24/'+name]=data
old,dest=sys.argv[1:]
assert Path(old).resolve()!=Path(dest).resolve()
assert hashlib.sha256(Path(old).read_bytes()).hexdigest()=="30a915b2c582bc62f659edd54244490a3bf821d9780abbe99ed5dcd875e18593"
with ZipFile(old) as prior, ZipFile(dest,'w',ZIP_DEFLATED,compresslevel=6) as z:
 assert 'finster/closure23/phase/README.md' in prior.namelist()
 h=prior.read('START-HERE.txt').decode()
 h='24 · The global ten-word interval and the constrained slope\nStart with finster/frontier24/README.md and finster/frontier24/Replay.md.\nOpen finster/frontier24/atlas/Frontier.html locally.\nResearch snapshot '+url+'\n\nPrior release follows.\n'+h
 extra['START-HERE.txt']=h.encode()
 for p in sorted(extra):
    node=ZipInfo(p);node.external_attr=0o100644<<16
    z.writestr(node,extra[p],compress_type=ZIP_DEFLATED,compresslevel=6)
 for p in prior.infolist():
    if p.filename!='START-HERE.txt':z.writestr(p,prior.read(p))
with ZipFile(dest) as z:
 names=z.namelist()
 assert len(set(names))==len(names) and z.testzip() is None
 for p,b in extra.items():assert z.read(p)==b
 print('validated',len(names),'archive members and',len(extra),'published additions including index')
print(sha)
