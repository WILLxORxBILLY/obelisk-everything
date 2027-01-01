from pathlib import Path
import sys,json
D={k:json.loads(Path('data',k+'.json').read_text())for k in ['service','joint','f19','optimum','effect','tail']}
s=Path('page.in').read_text().replace('__DATA__',json.dumps(D,separators=(',',':'))).replace('__JS__',Path('atlas.js').read_text())
p=Path('index.html')
if '--write' in sys.argv:p.write_text(s)
assert p.read_text()==s
print('PASS · standalone atlas')
