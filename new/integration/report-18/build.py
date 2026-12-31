import sys,json
from pathlib import Path
data={p.stem:json.loads(p.read_text()) for p in sorted(Path('certificates').glob('*.json'))}
for p in sorted(Path('packet').glob('*.json')):data[p.stem]=json.loads(p.read_text())
body=Path('theme.html').read_text()+Path('atlas.in').read_text()
s=body.replace('__SCRIPT__',Path('atlas.js').read_text()).replace('__PAYLOAD__',json.dumps(data,separators=(',',':')))
if '--write' in sys.argv:Path('index.html').write_text(s)
assert s==Path('index.html').read_text()
print('Offline atlas matches the paired echo matrices, forests, threshold tables and exact quantum certificate')
