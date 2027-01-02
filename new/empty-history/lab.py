from pathlib import Path
import json
get=lambda k:json.loads(Path('data',k+'.json').read_text())
d=dict(G=get('input')['rows'],tree=get('paths')['paths']['Tree']['tables'][0],
       words=get('paths')['tree_shortest'],blocks=get('returns')[0]['words'],
       frontier=get('certificates')['frontier'],law=get('law')['table'])
Path('Lab.html').write_text(Path('layout.html').read_text().replace('/*DATA*/',json.dumps(d,separators=(',',':'))))
