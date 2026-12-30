"""Build a portable atlas from the verified tables and the previous atlas style."""
import base64, json, csv
from pathlib import Path
root = Path(__file__).resolve().parent
old = root.parent/'atlas'
load = lambda name: json.loads((root / name).read_text())
data = dict(load('controls.json'), native=load('native/fixtures.json'),
            sizes=list(csv.DictReader((root/'scale/sizes.csv').read_text().splitlines())),
            masks=load('scale/masks.json'), width=load('../atlas/atlas.json')['width'])
for d in data['tags']['scale']:
    assert d['products'] == d['p']+1
    assert d['rank'] == 2**d['p']-1
for a in data['native']['fixtures'].values():
    assert len(a['bits']) == a['encoded_bits']
src = json.dumps(data, ensure_ascii=False, indent=1)+'\n'
tmpl = (old/'template.html').read_text()
css = tmpl.split('<style>')[1].split('</style>')[0]
logo = tmpl.split('<header>')[1].split('</header>')[0]
out = (root/'template.html').read_text().replace('%%CSS%%', css).replace('%%LOGO%%',logo)
out = out.replace('%%DATA%%',src)
for key,path in [('UNITS',root/'scale/fix.svg'),('WIDTH',old/'scale/width.svg')]:
    out = out.replace('%%'+key+'%%', base64.b64encode(path.read_bytes()).decode())
assert '%%' not in out
(root/'witness.html').write_text(out)
(root/'witness.json').write_text(src)
print('PASS',len(out),'characters and',len(src),'data characters')
