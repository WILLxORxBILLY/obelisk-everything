"""The offline atlas has no library, network or file dependencies."""
import os,json,base64,csv
from pathlib import Path
os.chdir(Path(__file__).resolve().parent)
root=Path("atlas")
data=json.loads((root/"data.json").read_text())
rows=list(csv.DictReader((root/"records.csv").open()))
assert len(rows)==294*len(data["laws"])
for j,law in enumerate(data["laws"]):
    block=rows[294*j:294*(j+1)]
    assert all(r['law']==law['label'] and int(r['record'])==i for i,r in enumerate(block))
    law["mass"]=[r['mass'] for r in block]
out=Path("template.html").read_text()
plates=sorted(root.glob("??-*.svg"))
titles=['The geometry of the Fork','Four occupation laws','Incidence and menu routing','Start-slot permutations',
        'The private controller','Changing signed geometry','A reversible exchange','Stationary paths',
        'The move-parity receipt','The full crossing section']
assert len(plates)==len(titles)
for j,(src,title) in enumerate(zip(plates,titles),1):
    key=f'@plate{j}@'
    assert out.count(key)==1
    out=out.replace(key,'<figure><img alt="'+title+'" src="data:image/svg+xml;base64,'+
       base64.b64encode(src.read_bytes()).decode()+'"></figure>')
assert out.count('@bank@')==1
out=out.replace('@bank@',json.dumps(data,separators=(',',':')).replace('<',r'\u003c'))
(root/'Atlas.html').write_text(out)
