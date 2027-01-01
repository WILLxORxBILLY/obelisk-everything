from pathlib import Path
import base64,hashlib,json
sources={}
for k in ['joins.json','Align.obl','Align.json','Alignment.md','grid.json','contacts.json','stock.json','source/three.json','transport/transport.json','transport/spans.json','../marked/packet.csv','../margins/panel.json','pins.txt','source/pins.log','Source.md','Return.md','Depth.md','Geometry.md','Population.md','transport/Transport.md','lean/Lean.md','Rim.obl','Rim.json','Complement.obl','Complement.json','Reach.obl','Reach.json','Parities.obl','Parities.json','transport/Comb.obl','transport/receipts.json']:
    s=Path(k).read_bytes()
    sources[k]=[hashlib.sha256(s).hexdigest(),base64.b64encode(s).decode()]
files=sorted(Path('atlas').glob('??-*.svg'));assert len(files)==10
imgs=''.join('<details><summary>'+p.stem.replace('-',' · ')+'</summary><div class="plates"><img alt="'+p.stem+'" src="data:image/svg+xml;base64,'+base64.b64encode(p.read_bytes()).decode()+'"></div></details>'for p in files)
html=Path('atlas.html').read_text().replace('@source@',json.dumps(sources)).replace('@plates@',imgs).replace('@code@',Path('atlas.js').read_text())
Path('atlas/Atlas.html').write_text(html)
