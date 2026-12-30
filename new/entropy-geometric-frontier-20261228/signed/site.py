from pathlib import Path
import base64, json, os
os.chdir(Path(__file__).resolve().parent)
def enc(p):
    return base64.b64encode(p.read_bytes()).decode()
a=Path('atlas')
s=Path("template.html").read_text()
data=json.loads((a/'source.json').read_text())
data['info']=json.loads((a/'information.json').read_text())
s=s.replace('@prior@',enc(Path('../clocks/atlas/Atlas.html')))
s=s.replace('@bank@',json.dumps(data,separators=(',',':')).replace('<',r'\u003c'))
for j,x in enumerate(sorted(a.glob('??-*.svg')),1):
    assert s.count('@%d@'%j)==1
    alt=['The sphere and cylinder','Signed-character order','Literal repair','Binary lag region','Sparse mark thresholds','Reversible memory','Information and waiting times'][j-1]
    s=s.replace('@%d@'%j,'<figure><img alt="'+alt+'" src="data:image/svg+xml;base64,'+enc(x)+'"></figure>')
assert j==7
(a/'Atlas.html').write_text(s)
