import json,base64
from pathlib import Path
def read(f):return json.loads(Path(f).read_text())
data=dict(stock=read('data/stock.json'),shift=read('data/shift.json'),frame=read('../22/cad/frame.json'))
v=Path('viewer.html').read_text()
for k,x in [('DATA',json.dumps(data,separators=(',',':'))),('PREV',base64.b64encode(Path('../22/atlas/index.html').read_bytes()).decode())]:
    assert v.count('/*'+k+'*/')==1
    v=v.replace('/*'+k+'*/',x)
Path('atlas/index.html').write_text(v)
