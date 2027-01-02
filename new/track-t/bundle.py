"""Export a reproducible research snapshot with the exact inputs used for replay."""
import hashlib,sys,subprocess,zipfile
from pathlib import Path
here=Path(__file__).resolve().parent
repo=here.parents[1]
v6=Path(sys.argv[1]).resolve()
base='a25691d80cf4c57c65c226ab09d0766fe9bf9c2c'
pin='5ef91bb9c3c6b99046c3fd0d788605ac82b76e89'
def git(directory,*args):
    return subprocess.check_output(['git','-C',directory,*args])
files={}
def collect(directory,commit,prefix,strip,paths):
    for path in git(directory,'ls-tree','-r','--name-only',commit,'--',*paths).decode().splitlines():
        files[prefix+path.removeprefix(strip)]=git(directory,'show',commit+':'+path)
collect(repo,'HEAD','','new/track-t/',['new/track-t'])
collect(repo,base,'snapshot/everything/','',[
    '1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/rust',
    'obl-20261223/obl/obelisk-core-stand-in'])
collect(v6,pin,'snapshot/v6/','',['engine/arena/hosts.py','engine/arena/evaluate.py'])
files['REVISION']=(git(repo,'rev-parse','HEAD').decode().strip()+'\n').encode()
files['SHA256SUMS']=''.join(hashlib.sha256(files[k]).hexdigest()+'  '+k+'\n' for k in sorted(files)).encode()
with zipfile.ZipFile(sys.argv[2],'w') as out:
    for k in sorted(files):
        out.writestr(zipfile.ZipInfo('track-t/'+k,(2027,1,2,0,0,0)),files[k],compress_type=zipfile.ZIP_DEFLATED)
