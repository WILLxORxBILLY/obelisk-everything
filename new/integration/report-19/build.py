import json,sys
from pathlib import Path
data={f.stem:json.loads(f.read_text())for f in sorted(Path('certificates').glob('*.json'))}
page=Path('page.in').read_text().replace('__DATA__',json.dumps(data,sort_keys=True,separators=(',',':'))).replace('__SCRIPT__',Path('atlas.js').read_text())
idx=Path('index.html')
if '--write'in sys.argv:idx.write_text(page)
assert idx.read_text()==page
print('Self-contained atlas matches the embedded certificates')
