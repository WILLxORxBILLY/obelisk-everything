import json,sys
from pathlib import Path
from fractions import Fraction as F
data={a.stem:json.loads(a.read_text())for a in sorted(Path('data').glob('*.json'))}
def tick(q):
    x=F(q)*1000
    return -(-x.numerator//x.denominator)
for tab in data['thresholds']:
    for z in tab:
        assert tick(z['lo'])==tick(z['hi'])
        z['tick']=tick(z['hi'])
for t in data['frontier']['types']:
    for z in t['stair']:z['tick']=tick(z['sign'])
page=Path('page.in').read_text().replace('__DATA__',json.dumps(data,separators=(',',':'))).replace('__SCRIPT__',Path('atlas.js').read_text())
idx=Path('index.html')
if '--write' in sys.argv:idx.write_text(page)
assert idx.read_text()==page
print('Offline atlas · rational classification at all 501 slider positions')
