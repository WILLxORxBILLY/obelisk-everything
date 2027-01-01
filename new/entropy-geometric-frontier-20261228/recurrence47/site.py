from pathlib import Path
import base64,hashlib,json
sources={}
for k in ['hex.json','Hex.md','Hex.obl','Hex.json','hex.py','hex-peer.log','path.json','menu.json','reach.json','bank/bank.json','../marked/packet.csv','pins.txt','Reach.md','Floor.md','Service.md','Receipt.md','Horizon.md','Width.md','bank/Bank.md','lean/Section.lean','Gate.obl','Gate.json','Grade.obl','Grade.json','Orders.obl','Orders.json','Window.obl','Window.json','reach.py','path.py','menu.py','replay_words.py','native.py','judge.log','lean/lean.log']:
    s=Path(k).read_bytes()
    sources[k]=[hashlib.sha256(s).hexdigest(),base64.b64encode(s).decode()]
files=sorted(Path('atlas').glob('??-*.svg'));assert len(files)==9
imgs=''.join('<details><summary>'+p.stem.replace('-',' · ')+'</summary><div class="plates"><img alt="'+p.stem+'" src="data:image/svg+xml;base64,'+base64.b64encode(p.read_bytes()).decode()+'"></div></details>'for p in files)
html=Path('atlas.html').read_text().replace('@source@',json.dumps(sources)).replace('@plates@',imgs).replace('@code@',Path('atlas.js').read_text())
Path('atlas/Atlas.html').write_text(html)
