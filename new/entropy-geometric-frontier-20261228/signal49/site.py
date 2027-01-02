from pathlib import Path
import base64,hashlib,json,gzip
def enc(s):return base64.b64encode(s).decode()
source={}
for k in ("live.json","panels.json","grid.json","hidden.json","experiment.json","../marked/packet.csv","../floor48/rail.py","../floor48/charge.py","../floor48/tour8.json","../floor48/panel.json","../marked/Arc.md","../floor48/Floor.md","lean/Section.lean","lean/lean.log","pins.txt",*sorted(str(p) for ext in ("md","py","obl","log")for p in Path(".").glob("*."+ext))):
 s=Path(k).read_bytes()
 source[k]=[hashlib.sha256(s).hexdigest(),enc(gzip.compress(s,mtime=0))]
files=sorted(Path('atlas').glob('??-*.svg'));assert len(files)==8
plates=''.join('<details><summary>'+p.stem.replace('-',' · ')+'</summary><div class="plate"><img alt="'+p.stem+'" src="data:image/svg+xml;base64,'+enc(p.read_bytes())+'"></div></details>'for p in files)
s=Path('atlas.html').read_text().replace('@plates@',plates).replace('@packed@',json.dumps(source)).replace('@script@',Path('atlas.js').read_text())
Path('atlas/Atlas.html').write_text(s)
