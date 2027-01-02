from pathlib import Path
import json
from shape import load
def get(s):return json.loads(Path('data',s+'.json').read_text())
t=load()[8]
d=get('cube')
d.update(get('counterpast')['past'])
d['history']={i:t[i][0] for i in set(d['reverse'])}
d['panels']=get('certificate')['valid'][:2]
Path('Lab.html').write_text(Path('lab.template').read_text().replace('/*INPUT*/',json.dumps(d,separators=(',',':'))))
