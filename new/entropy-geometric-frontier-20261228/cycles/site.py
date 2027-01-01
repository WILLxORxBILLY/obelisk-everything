from pathlib import Path
import base64,hashlib,json
sources={}
for k in ['data.json','gauge.json','horizon.json','flow.json','../marked/packet.csv','bounds.json','native/traces.json','macros/catalog.json','macros/menus.json','height.log','tape.log','macros/macros.log','native/execute.log']:
    s=Path(k).read_bytes()
    sources[k]=[hashlib.sha256(s).hexdigest(),base64.b64encode(s).decode()]
files=sorted(Path('atlas').glob('??-*.svg'));assert len(files)==11
imgs=''.join('<details><summary>'+p.stem.replace('-',' · ')+'</summary><div class="plates"><img alt="'+p.stem+'" src="data:image/svg+xml;base64,'+base64.b64encode(p.read_bytes()).decode()+'"></div></details>'for p in files)
html=Path('atlas.html').read_text().replace('@source@',json.dumps(sources)).replace('@plates@',imgs).replace('@code@',Path('atlas.js').read_text())
Path('atlas/Atlas.html').write_text(html)
