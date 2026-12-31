"""Make the explorer self-contained, without fetching scripts, fonts or data."""
from resident import save
from pathlib import Path
import json
s=Path('atlas.in').read_text()
d={k:json.loads(Path(k+'.json').read_text())for k in ('forms','routes','live','clean','pole')}
save('../resident.html',s.replace('@@DATA@@',json.dumps(d,separators=(',',':'))))
