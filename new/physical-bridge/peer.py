from pathlib import Path
from functools import reduce
import re
def convert(s):
 def f(m):
  words=m[1].split(',')
  return reduce(lambda a,b:'enact('+a+','+b+')',words)
 s=re.sub(r'enact\(((?:\w+,){2,}\w+)\)',f,s)
 s=re.sub(r'enact\((w\d+),(w\d+),(enact\(w\d+,"inv"\)),(enact\(w\d+,"inv"\))\)',r'enact(enact(enact(\1,\2),\3),\4)',s)
 return s
import gzip,subprocess,os,json,hashlib,tempfile
records=[]
with tempfile.TemporaryDirectory() as tmp:
 for name in ['LocalGeometry','StateGeometry']:
  raw=gzip.decompress(Path('peer/'+name+'.obl.gz').read_bytes())
  blocks=re.split('(?m)(?=^model )',raw.decode())
  assert len(blocks)==3
  for k,t in enumerate(blocks[1:],1):
   original=t
   if (name,k) in [('StateGeometry',1),('LocalGeometry',2)]:t=convert(t)
   p=Path(tmp)/'model.obl';p.write_text(t)
   r=subprocess.run([os.environ['OBL'],'run',str(p)],capture_output=True,check=True)
   obj=json.loads(r.stdout)['payload']
   js=obj['result']['judgments']
   assert all(j['satisfied'] for j in js)
   records.append([name,k,hashlib.sha256(raw).hexdigest(),t!=original,hashlib.sha256(t.encode()).hexdigest(),len(js),hashlib.sha256(r.stdout).hexdigest()])
   print(name,k,len(js),flush=True)
Path('data/peer.json').write_text(json.dumps(records,indent=1)+'\n')
