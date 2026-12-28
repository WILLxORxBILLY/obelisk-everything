import json,sys,re
from pathlib import Path
from check import run,kernel
assert kernel.sha(kernel.EXE.read_bytes())==kernel.PIN
C=[]
for p in sorted(Path('cases').glob('*.obl')):
 try:
  s=p.read_text()
  assert all(k not in s for k in ('import ','include ','exec ','../'))
  r=run(p)
  if r:C.append(r)
  else:print('bad',p)
 except Exception as e:print(p,e)
Path('casechecks.json').write_text(json.dumps(C,indent=1))
print(len(C),sum(r['checks']for r in C))
