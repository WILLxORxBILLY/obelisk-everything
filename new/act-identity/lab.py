from pathlib import Path
import json
e={i:json.loads(Path('data',i+'.json').read_text()) for i in ('births','past','witness','local','actions')}
Path('Lab.html').write_text(Path('lab.template').read_text().replace('EVIDENCE',json.dumps(e,separators=(',',':'))))
