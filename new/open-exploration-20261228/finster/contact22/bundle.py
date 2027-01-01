"""Rebuild the archive from the previous release plus this pinned increment.

Usage in a Git checkout with the two peer commits and f25b2af8 available
    python3 -B bundle.py path/to/21-Audit.zip path/to/22-Audit.zip
"""
from pathlib import Path
from zipfile import ZipFile,ZipInfo,ZIP_DEFLATED
import hashlib,subprocess as sp,sys
assert __debug__
here=Path(__file__).resolve().parent
def git(*args):return sp.check_output(['git','-C',str(here),*args])
def files(*args):return git(*args).decode().splitlines()
sha=git('rev-parse','HEAD').decode().strip()
slug='new/open-exploration-20261228/finster/contact22'
url='https://github.com/WILLxORxBILLY/obelisk-everything/tree/'+sha+'/'+slug
src='f25b2af838cbf6afed3f037d5a496e9ae735558f'
base='e7f8beab0a26fc7448488cd35b315548e49dc4b3'
peer='1f0930b320d50205b6890bc652eeae95635e1ed3'
extra={}
for digest,p in (s.split() for s in (here/'origin.sha256').read_text().splitlines()):
 p='finster-20261230/'+p[2:]
 b=git('show',src+':'+p)
 assert hashlib.sha256(b).hexdigest()==digest
 extra['Claude-f25b2af8/'+p]=b
for pin,path in [(base,'algorithm-20261223/ALGORITHM.md'),(peer,'new/joint-acquisition-frontier/PRESENTATION-INVARIANT-DISCOVERY-20270101.md')]:
 extra['References/'+pin[:8]+'/'+path.split('/')[-1]]=git('show',pin+':'+path)
for name in files('ls-files','.'):
 data=git('show','HEAD:'+slug+'/'+name)
 assert (here/name).read_bytes()==data
 extra['finster/contact22/'+name]=data
old,dest=sys.argv[1:]
assert Path(old).resolve()!=Path(dest).resolve()
with ZipFile(old) as prior, ZipFile(dest,'w',ZIP_DEFLATED,compresslevel=6) as z:
 assert 'finster/cubic21/rotate/README.md' in prior.namelist()
 h=prior.read('START-HERE.txt').decode()
 h='22 · Finster directed comparison and joint force\nStart with finster/contact22/README.md and finster/contact22/Replay.md.\nOpen finster/contact22/atlas/Contact.html locally.\nResearch snapshot '+url+'\nNew source inputs in Claude-f25b2af8 and References.\n\nPrior release follows.\n'+h.replace('Reports 127–134','Reports 127–135')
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
