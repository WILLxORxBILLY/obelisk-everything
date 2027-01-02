from pathlib import Path
import base64,hashlib,json,gzip
def enc(s):return base64.b64encode(s).decode()
source={}
for k in ('panel.json','faults.py','Faults.md','faults.json','bridge.json','compass.json','stock.json','tour8.json','flow.json','matching.json','../marked/packet.csv','../recurrence47/Hex.md','Floor.md','Charge.md','Response.md','Control.md','pins.txt','rail.py','charge.py','native.py','bridge.py','compass.py','Tour.obl','Context.obl','Readout.obl','judge.log','lean/Section.lean','lean/lean.log'):
 s=Path(k).read_bytes()
 source[k]=[hashlib.sha256(s).hexdigest(),enc(gzip.compress(s,mtime=0))]
files=sorted(Path('atlas').glob('??-*.svg'));assert len(files)==8
plates=''.join('<details><summary>'+p.stem.replace('-',' · ')+'</summary><div class="plate"><img alt="'+p.stem+'" src="data:image/svg+xml;base64,'+enc(p.read_bytes())+'"></div></details>'for p in files)
s=Path('atlas.html').read_text().replace('@plates@',plates).replace('@packed@',json.dumps(source)).replace('@script@',Path('atlas.js').read_text())
Path('atlas/Atlas.html').write_text(s)
