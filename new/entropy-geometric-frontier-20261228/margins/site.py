from pathlib import Path
import base64,hashlib,json
sources={}
for k in ['panel.json','attachment.json','order/data.json','spectra.json','menus.json','native/panels.json','../marked/packet.csv','moves.csv','pins.txt','tours.log','native/receipts.json','aligned.json','native/Margins.obl','Aligned.obl','Moments.md','Spectra.md','Menus.md','Attachment.md','order/Order.md','native/Native.md']:
    s=Path(k).read_bytes()
    sources[k]=[hashlib.sha256(s).hexdigest(),base64.b64encode(s).decode()]
files=sorted(Path('atlas').glob('??-*.svg'));assert len(files)==7
imgs=''.join('<details><summary>'+p.stem.replace('-',' · ')+'</summary><div class="plates"><img alt="'+p.stem+'" src="data:image/svg+xml;base64,'+base64.b64encode(p.read_bytes()).decode()+'"></div></details>'for p in files)
html=Path('atlas.html').read_text().replace('@source@',json.dumps(sources)).replace('@plates@',imgs).replace('@code@',Path('atlas.js').read_text())
Path('atlas/Atlas.html').write_text(html)
