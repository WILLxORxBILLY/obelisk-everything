from pathlib import Path
import json,sys
def read(s):return json.loads(Path(s+'.json').read_text())
data=dict(small=read('evidence/triples'),short=read('evidence/shortest'),rows=[22,41,73,134,97,146,148,104],route=read('evidence/route'),native=read('evidence/native'),depth=read('persistence/depth'),forest=read('evidence/forest'))
html=Path('lab.html').read_text().replace('__DATA__',json.dumps(data,separators=(',',':'))).replace('__CODE__',Path('lab.js').read_text())
f=Path('index.html')
if '--record' in sys.argv:f.write_text(html)
assert f.read_text()==html
