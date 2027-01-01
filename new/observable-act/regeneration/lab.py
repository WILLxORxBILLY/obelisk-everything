import json
from pathlib import Path
D=dict(orders=json.load(open('data/tape.json'))['orders'],posts=json.load(open('cad/validation.json'))['posts'])
Path('Lab.html').write_text(Path('layout.html').read_text().replace('__DATA__',json.dumps(D,separators=(',',':'))))
