from itertools import combinations,product
from pathlib import Path
import json,subprocess,math
from sys import path;path.insert(0,"../Foundations")
from lift import ids
def run(name,steps):
 r={'steps':[dict(op=o,input=v) for o,v in steps],'outputs':list(range(len(steps)))}
 def call():
  z=subprocess.run(['../../obelisk-core/obelisk','run'],input=json.dumps(r),text=True,capture_output=True)
  if z.returncode:raise ValueError((z.stderr,z.stdout[:500]))
  return json.loads(z.stdout)
 res=call();r['expected']=res['sha256'];assert call()==res
 Path('receipts/'+name+'.json').write_text(json.dumps(dict(request=r,result=res)))
 print(name,res['sha256'])
 return [x['value'] for x in res['results']]
