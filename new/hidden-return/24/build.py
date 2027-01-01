import json,base64
from pathlib import Path
def read(f):return json.loads(Path(f).read_text())
data=read('data/exact.json')
data['minimax']=read('data/minimax.json')
v=Path('viewer.html').read_text()
for k,x in [('DATA',json.dumps(data,separators=(',',':'))),('PREV',base64.b64encode(Path('../23/atlas/index.html').read_bytes()).decode())]:
    assert v.count('/*'+k+'*/')==1
    v=v.replace('/*'+k+'*/',x)
Path('atlas/index.html').write_text(v)
