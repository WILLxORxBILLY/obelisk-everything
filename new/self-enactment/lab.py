import json
from pathlib import Path
load=lambda tag:json.loads(Path('data',tag+'.json').read_text())
t=load('turns');t['examples']=load('orders')['examples']
Path('Lab.html').write_text(Path('lab.template').read_text().replace('/*DATA*/',json.dumps(t,separators=(',',':'))))
