from pathlib import Path
from service import *
D={k:load('data/'+k+'.json')for k in ['stream','front','actor','reread','joint']}
s=Path('page.in').read_text().replace('__DATA__',json.dumps(D,separators=(',',':'))).replace('__JS__',Path('atlas.js').read_text())
p=Path('index.html')
if '--write' in sys.argv:p.write_text(s)
assert p.read_text()==s
print('PASS · standalone atlas')
