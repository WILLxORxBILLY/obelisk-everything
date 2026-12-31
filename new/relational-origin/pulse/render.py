"""One file, no network calls. Import only the inspected styles and SVG primitives."""
import json,sys
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parent.parent/'resident'))
from resident import save
base=Path('../resident/atlas.in').read_text()
style=base.split('<style>')[1].split('</style>')[0]
utilities=base[base.index('const el='):base.index('let timer=null;')]
bridge=[json.loads(t)[2:]for t in Path('bridge.jsonl').read_text().splitlines()]
data=dict(lengths=json.loads(Path('lengths.json').read_text()),prices=json.loads(Path('prices.json').read_text()),cases=json.loads(Path('cases.json').read_text()),bridge=bridge)
s=Path('atlas.in').read_text().replace('@@STYLE@@',style).replace('@@UTIL@@',utilities).replace('@@DATA@@',json.dumps(data,separators=(',',':')))
save('../pulse.html',s)
