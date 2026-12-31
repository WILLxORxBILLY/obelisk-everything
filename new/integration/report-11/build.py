"""Deterministic offline edition, including the complete field and interval certificates."""
import json,sys
from pathlib import Path
data={p.stem:json.loads(p.read_text()) for p in sorted(Path('certificates').glob('*.json'))}
src=Path('theme.html').read_text()+Path('atlas.in').read_text()
src=src.replace('__PAYLOAD__',json.dumps(data,separators=(',',':'),ensure_ascii=False)).replace('__SCRIPT__',Path('atlas.js').read_text())
if '--write' in sys.argv:Path('index.html').write_text(src)
assert src==Path('index.html').read_text()
print('Offline atlas and embedded data match')
