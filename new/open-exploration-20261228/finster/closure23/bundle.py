"""Rebuild the archive from the previous release plus this pinned increment.

Usage in a Git checkout at the release commit
    python3 -B bundle.py path/to/22-Audit.zip path/to/23-Audit.zip
"""
from pathlib import Path
from zipfile import ZipFile,ZipInfo,ZIP_DEFLATED
import hashlib,subprocess as sp,sys
assert __debug__
here=Path(__file__).resolve().parent
def git(*args):return sp.check_output(['git','-C',str(here),*args])
def files(*args):return git(*args).decode().splitlines()
sha=git('rev-parse','HEAD').decode().strip()
slug='new/open-exploration-20261228/finster/closure23'
url='https://github.com/WILLxORxBILLY/obelisk-everything/tree/'+sha+'/'+slug
extra={}
for name in files('ls-files','.'):
 data=git('show','HEAD:'+slug+'/'+name)
 assert (here/name).read_bytes()==data
 extra['finster/closure23/'+name]=data
old,dest=sys.argv[1:]
assert Path(old).resolve()!=Path(dest).resolve()
assert hashlib.sha256(Path(old).read_bytes()).hexdigest()=="f6a4237a5491cb190575c40b5b1ee139b4970a30f2554cd5835b3531bba70a30"
with ZipFile(old) as prior, ZipFile(dest,'w',ZIP_DEFLATED,compresslevel=6) as z:
 assert 'finster/cubic21/rotate/README.md' in prior.namelist()
 h=prior.read('START-HERE.txt').decode()
 h='23 · Finster transition and sharp thresholds\nStart with finster/closure23/README.md and finster/closure23/Replay.md.\nOpen finster/closure23/atlas/Transition.html locally.\nResearch snapshot '+url+'\n\nPrior release follows.\n'+h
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
