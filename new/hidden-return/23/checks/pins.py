"""Repository-only byte audit and small reading extracts. No code from a study is executed."""
import hashlib,subprocess,sys,io,zipfile
from pathlib import Path
here=Path(__file__).resolve().parents[1]
root=here.parents[2]
def git(*v):return subprocess.check_output(['git',*v],cwd=root)
def rev(r):return git('rev-parse',r+'^{commit}').decode().strip()
base=rev('d92abba42');prior=rev('ccdeb8214');ten=rev('596fbe54');algorithm=rev('4e55549d9')
files={}
def audit(r,p):
    blob=git('rev-parse',r+':'+p).decode().strip()
    data=git('show',blob)
    files[r,p]=(blob,hashlib.sha256(data).hexdigest())
    return data
def save(f,data):
    p=here/f
    if '--emit'in sys.argv:p.write_bytes(data)
    assert data==p.read_bytes(),f
def pp(txt,lines):
    return b''.join(txt.splitlines(keepends=True)[a-1:b][j].rstrip()+b'\n' for a,b in lines for j in range(b-a+1))
alg=audit(algorithm,'algorithm-20261223/ALGORITHM.md')
save('source/Protocol.md',pp(alg,[(392,406),(1283,1336)]).strip()+b'\n')
audit(algorithm,'algorithm-20261223/checks/lean/Chain.lean')
ev=audit(algorithm,'algorithm-20261223/checks/obl_eval2.py')
# original check uses literal lists via eval. Keep the pristine blob pin and run on generated cases only.
save('source/obl_eval2.py',b'\n'.join(line.rstrip() for line in ev.split(b'\n')))
folder='1-obl-language/20261222-repo-obelisk-obl-foundations/'
for j in [*range(1,8),*range(11,33)]:
    audit(base,folder+'sources/spec/'+('D'+str(j)if j<8 else 'F'+str(j-10))+'/text.md')
for p in ['fundamental-9d56c052/DICTIONARY.md','fundamental-9d56c052/examples/04_operational_memory_and_permissions.obl','sources/obelisk-v7/core/Obelisk/SharedPorts.lean','fundamental-9d56c052/lean/StandardComplexity.lean']:
    audit(base,folder+p)
z=audit(base,'5-conversations/20261223-drive-recovery-syntheses/Codex-Obelisk-all-recoverable-breakthrough-passages-20261222.zip')
with zipfile.ZipFile(io.BytesIO(z))as f:
    member='sources/SRC-1d550a35ee745fa0-Fork-0527-to-0547-reconstruction.md'
    txt=f.read(member)
    save('source/Fork.md',(member+' · SHA256 '+hashlib.sha256(txt).hexdigest()+'\n\n').encode()+pp(txt,[(389,424),(500,513),(721,804)]).strip()+b'\n')
for r,p in [(ten,'10/CUTOFF.md'),(prior,'10/SHARP.md'),(prior,'10/data/certificates.json'),(prior,'03/REPORT-03.md'),(prior,'04/REPORT-04.md'),(prior,'22/REPORT-22.md'),(prior,'22/ROUTE.md'),(prior,'22/UNBOUNDED.md'),(prior,'22/relay.py'),(prior,'22/data/mount.json')]:
    data=audit(r,'new/hidden-return/'+p)
    assert data==(here.parent/p).read_bytes()
audit(rev('93a9ec57'),'new/integration/report-26/01-contract.md')
audit(rev('3301c195'),'new/source-continuity/Proof.md')
save('checks/pins.tsv',''.join(f'{r} {b} {h} {p}\n' for (r,p),(b,h)in files.items()).encode())
print(len(files),'commit, blob, SHA256 and path checks passed')
