from pathlib import Path
import base64,hashlib,json,gzip
def enc(s):return base64.b64encode(s).decode()
source={}
for k in ("scan.cpp","../attach52/twins.json","../attach52/seal.json","../attach52/repair.json","../attach52/lags.json","../contact51/wires.json","../contact51/monitor.json","../contact51/return.json","../contact51/family.json","../contact51/Orbit.obl","../contact51/schedule.py","../marked/packet.csv","../present50/filter.json","../present50/boxes.json","../present50/walk.py","../present50/boot.json","../present50/walk.json","../cycle/winner.txt","../marked/Arc.md","../marked/Geometry.md","lean/lean.log","pins.txt",*sorted(str(p) for p in Path("lean").glob("*.lean")),*sorted(str(p) for ext in ("md","py","obl","json","log","sh")for p in Path(".").glob("*."+ext))):
 if k=="browser.log":continue
 s=Path(k).read_bytes()
 source[k]=[hashlib.sha256(s).hexdigest(),enc(gzip.compress(s,mtime=0))]
files=sorted(Path('atlas').glob('??-*.svg'));assert len(files)==9
plates=''.join('<details><summary>'+p.stem.replace('-',' · ')+'</summary><div class="plate"><img alt="'+p.stem+'" src="data:image/svg+xml;base64,'+enc(p.read_bytes())+'"></div></details>'for p in files)
s=Path('atlas.html').read_text().replace('@plates@',plates).replace('@packed@',json.dumps(source)).replace('@script@',Path('atlas.js').read_text())
Path('atlas/Atlas.html').write_text(s)
