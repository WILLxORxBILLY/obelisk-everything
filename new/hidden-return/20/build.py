import json
from pathlib import Path
d={s:json.loads(Path('data',s+'.json').read_text())for s in ['live','fixed','bridge','packet','shift','stock']}
d['labels']=json.loads(Path('../19/source/descent.json').read_text())['records']
h=Path('atlas.html').read_text()
assert h.count('INLINE20')==1
Path('atlas/index.html').write_text(h.replace('INLINE20',json.dumps(d,separators=(',',':'))))
