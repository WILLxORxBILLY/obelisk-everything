"""Offline atlas. Downloads data for the visible figures and both exact contacts."""
from pathlib import Path
import sys,json
files=['cycles']+[p+'-'+q for p in ['fourteen','sixteen'] for q in ['contact','bounds','matrix']]
data={p:json.loads(Path('certificates/'+p+'.json').read_text()) for p in files}
body=Path('theme.html').read_text()+Path('atlas.in').read_text()
s=body.replace('__SCRIPT__',Path('atlas.js').read_text()).replace('__PAYLOAD__',json.dumps(data,separators=(',',':')))
if '--write' in sys.argv:Path('index.html').write_text(s)
assert s==Path('index.html').read_text()
print('Offline atlas matches source and embedded data')
