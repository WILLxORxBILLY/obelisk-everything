from pathlib import Path
import sys,json,gzip
here=Path('certificates')
old=Path('../report-16/certificates')
data={p.stem:json.loads(p.read_text()) for p in sorted(here.glob('*.json'))}
for k in ['fold','service','clock']:data[k]=json.loads((old/(k+'.json')).read_text())
for k,p in [('mass',old),('carrier',here)]:data[k]=json.loads(gzip.decompress((p/(k+'.json.gz')).read_bytes()))
data['bounds']=dict(clock=[1050,1092],quantum=[27556,27560],classical=[27558,27560])
body=Path('theme.html').read_text()+Path('atlas.in').read_text()
s=body.replace('__SCRIPT__',Path('atlas.js').read_text()).replace('__PAYLOAD__',json.dumps(data,separators=(',',':')))
if '--write' in sys.argv:Path('index.html').write_text(s)
assert s==Path('index.html').read_text()
print('Offline atlas matches the common-symbol carrier, source data and exact certificate controls')
