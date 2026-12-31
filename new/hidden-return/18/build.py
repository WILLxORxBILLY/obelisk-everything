from pathlib import Path
import json
d={k:json.loads(Path('data',k+'.json').read_text()) for k in ('bank','frontier','stream','combined','routes')}
d['menu']=json.loads(Path('../17/data/seam.json').read_text())['menu']
Path('atlas/index.html').write_text(Path('atlas.html').read_text().replace('INLINE18',json.dumps(d,separators=(',',':'))))
