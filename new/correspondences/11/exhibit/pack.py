"""Write the portable replay in a directory outside the checkout."""
import hashlib,zipfile,sys,subprocess,tempfile,os
from pathlib import Path
path=Path(sys.argv[1]).resolve()
assert path.suffix=='.zip' and path.parent!=Path.cwd()
names=[p for p in sorted(Path.cwd().iterdir()) if p.is_file() and p.name!='SHA256SUMS']
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
Path('SHA256SUMS').write_text(''.join(f'{sha(p)}  {p.name}\n' for p in names))
root='Obelisk-11/'
with zipfile.ZipFile(path,'w',compression=zipfile.ZIP_DEFLATED)as z:
 for p in [Path('../SHA256SUMS')]+[Path('..')/line.split('  ')[1]for line in Path('../SHA256SUMS').read_text().splitlines()]:
    z.write(p,root+p.relative_to('..').as_posix())
 for p in names+[Path('SHA256SUMS')]:
    z.write(p,root+'exhibit/'+p.name)
with zipfile.ZipFile(path)as z,tempfile.TemporaryDirectory(dir=path.parent)as t:
 assert z.testzip() is None
 z.extractall(t)
 f=Path(t)/root
 for cmd,where in [(['-I','replay.py'],f),(['-IB','tables.py','--check'],f/'exhibit'),(['-IB','census.py'],f/'exhibit')]:
    subprocess.run([sys.executable,*cmd],cwd=where,check=True,env={k:v for k,v in os.environ.items() if k not in ['LEAN','REPO','OBELISK','PRIMARY','NODE']})
 subprocess.run(['sha256sum','--check','--quiet','SHA256SUMS'],cwd=f/'exhibit',check=True)
 print('Archive entries',len(z.namelist()),sha(path))
