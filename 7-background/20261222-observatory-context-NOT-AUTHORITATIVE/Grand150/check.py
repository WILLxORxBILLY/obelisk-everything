import json,subprocess,hashlib,sys,os
from pathlib import Path
sys.path.insert(0,'../house-29203/network/sovereign')
import kernel
out=Path('receipts');out.mkdir(exist_ok=True)
def run(p):
 p=Path(p);b=p.read_bytes();digest=kernel.sha(b)
 target=out/(p.stem+'-'+p.parent.name+'.json')
 if target.exists():
  prior=json.loads(target.read_text())
  if prior['source']==digest and not os.getenv('REPLAY'):return prior
 try:
  v,r=kernel.run(b.decode(),'.')
 except Exception as e:
  res=subprocess.run([kernel.EXE,'run',str(p.resolve())],capture_output=True)
  print('FAILED',p,res.stderr.decode()[:240],res.stdout.decode()[-360:],str(e),flush=True)
  return None
 d=dict(path=str(p),source=digest,receipt=r,checks=sum(l.strip().startswith(('refute ','prove '))for l in b.decode().splitlines()))
 target.write_text(json.dumps(d,indent=1))
 return d
if __name__=='__main__':
 assert kernel.sha(kernel.EXE.read_bytes())==kernel.PIN
 a=[run(p) for p in sorted(Path('studies').glob('*.obl'))]
 b=[r for r in a if r]
 print(len(a),len(b),sum(r['checks']for r in b))
 Path('checks.json').write_text(json.dumps(b,indent=1))
