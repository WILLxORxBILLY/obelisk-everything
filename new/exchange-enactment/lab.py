"""Pack only local evidence, without a server."""
from pathlib import Path
import json
e={k:json.loads(Path('data',k+'.json').read_text()) for k in ['choice','production','tours','synthesis']}
Path('Lab.html').write_text(Path('lab.template').read_text().replace('EVIDENCE',json.dumps(e,separators=(',',':'))))
