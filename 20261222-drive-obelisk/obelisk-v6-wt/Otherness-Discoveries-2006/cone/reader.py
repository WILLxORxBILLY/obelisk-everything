import json,math,os
from pathlib import Path
root=Path(__file__).resolve().parent.parent;os.chdir(root)
data=json.load(open('cone/exact.json'))
for record in data:
 for u in record['frames']:
  v=list(map(int,u['v']));r=list(map(int,u['probe']));m=max(map(abs,v))
  u['v']=[float('%.10g'%(i/m)) for i in v];u['probe']=[i/(2*m) for i in r]
  assert (max(map(abs,u['probe']))==0)==(u is not record['frames'][-1])
Path('Read.html').write_text(Path('cone/template.html').read_text().replace('INLINE_EVIDENCE',json.dumps(data,separators=(',',':'))))
