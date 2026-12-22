from inventory import *
from zipfile import ZipFile
sys.path.insert(0,'../house-29203/network/sovereign')
import kernel
p=P.home()/'Downloads/Obelisk-Column-Recovery-28724.zip';z=ZipFile(p)
prefix=p.stem+'/'
assert z.testzip() is None
rows=z.read(prefix+'SHA256SUMS.txt').decode().splitlines()
out=[]
for row in rows:
 h,f=row.split('  ',1)
 b=z.read(prefix+f)
 assert sha(b)==h
 if not f.endswith('.obl'):continue
 s=b.decode()
 if special.search(s)or sensitive.search(s):print('skip',f);continue
 _,r=kernel.run(s,'.')
 out.append(dict(file=f,digest=h,receipt=r,tests=len(re.findall(r'(?m)^\s*(?:prove|refute)\b',s))))
print(len(rows),len(out),sum(x['tests']for x in out))
P('hermes-audit.json').write_text(json.dumps(dict(source=str(p),digest=sha(p.read_bytes()),manifest=len(rows),results=out),indent=1))
