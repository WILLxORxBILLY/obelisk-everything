import json
from pathlib import Path
def read(t):return json.loads(Path('data',t+'.json').read_text())
D=read('input');del D['formula']
D.update(read('twins'))
D['layers']=read('layers')['layers']
D['examples']=[{k:v for k,v in s.items()if k!='core'}for s in read('lifts')['samples']]
Path('Lab.html').write_text(Path('lab.template').read_text().replace('@@DATA@@',json.dumps(D,separators=(',',':'))))
