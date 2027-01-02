from pathlib import Path
import json
data=json.loads(Path('data/cases.json').read_text())
Path('Lab.html').write_text(Path('lab.template').read_text().replace('/*MAPS*/',json.dumps(data['steps'])))
