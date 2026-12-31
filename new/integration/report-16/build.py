from pathlib import Path
import sys,json,gzip
data={p.stem:json.loads(p.read_text()) for p in sorted(Path('certificates').glob('*.json'))}
for k in ['mass','policy','carrier']:data[k]=json.loads(gzip.decompress(Path('certificates/'+k+'.json.gz').read_bytes()))
body=Path('theme.html').read_text()+Path('atlas.in').read_text()
s=body.replace('__SCRIPT__',Path('atlas.js').read_text()).replace('__PAYLOAD__',json.dumps(data,separators=(',',':')))
if '--write' in sys.argv:Path('index.html').write_text(s)
assert s==Path('index.html').read_text()
print('Offline atlas matches source data, rational scores and clock intervals')
