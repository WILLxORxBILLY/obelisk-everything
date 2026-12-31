from pathlib import Path
import json
d={n:json.loads(Path('data',n+'.json').read_text()) for n in ('live','continuation','orders','time','joint','full')}
Path('atlas/index.html').write_text(Path('atlas.html').read_text().replace('INLINE19',json.dumps(d,separators=(',',':'))))
