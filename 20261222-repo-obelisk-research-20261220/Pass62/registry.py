import sys,hashlib,json
from pathlib import Path
d=Path('../house-29203/network/meaning')
sys.path.insert(0,str(d.parent/'sovereign'))
import kernel
a=json.load(open(d/'registry.json'))
assert a['engine']==kernel.PIN
results=[]
for p,r in a['programs'].items():
 b=(d/p).read_bytes()
 assert hashlib.sha256(b).hexdigest()==r['sha256']
 try:
  v,h=kernel.run(b.decode(),'.');status='match' if h==r['receipt'] else 'different'
 except Exception as e:status=str(e);h=''
 results.append((p,r['judgments'],status,h))
Path('replay.json').write_text(json.dumps(results,indent=1))
print(len(results),sum(r[1] for r in results),sum(r[2]=='match' for r in results),[r[:3] for r in results if r[2]!='match'][:4])
