from check import kernel,run
import json,os
from pathlib import Path
assert kernel.sha(kernel.EXE.read_bytes())==kernel.PIN
os.environ['REPLAY']='1'
results={}
for name in ['traces','cases','return','compiled','groups','.']:
 paths=sorted(Path(name).glob('*.obl'))
 count=0
 for p in paths:
  if name in ('return','compiled','groups'):
   before=json.load(open(name+'.json'))[int(p.stem)-1]
  else:before=json.loads((Path('receipts')/(p.stem+'-'+p.parent.name+'.json')).read_text())
  now=run(p)
  assert now['receipt']==before['receipt'],p
  count+=now['checks']
 results[name]=[len(paths),count]
print(results)
Path('audit.json').write_text(json.dumps(results,indent=2))
