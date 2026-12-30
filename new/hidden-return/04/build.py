from pathlib import Path
import json,csv
def read(p):return json.loads(Path('data/'+p+'.json').read_text())
data={p:read(p) for p in ('menus','paths','plans','ledgers','clocks')}
data['memory']={r['rho']+'|'+r['t']:r for r in csv.DictReader(Path('../02/data/memory.csv').open()) if r['menu']=='switch'}
Path('atlas/index.html').write_text(Path('atlas.template.html').read_text().replace('SOURCE_DATA',json.dumps(data,separators=(',',':'))))
