"""Assemble the offline atlas with the prior studies intact."""
from pathlib import Path
import json,re
from residual import read
head,body=Path('../15/atlas/index.html').read_text().split('const DATA=')
old,js=body.split(';\nconst $=')
data=json.loads(old);data['paths'].update(read('paths'))
for n in ['demo','aperture','residual']:data[n+'16']=read(n)
head=head.replace('Report 15','Report 16').replace('Obelisk 15','Obelisk 16').replace('What survives the last tick?','Can a prediction return?').replace('Follow two hidden mass tables, sample their endpoint profiles and test which future questions one last reading can answer.','Test the three residual correlations together. Then trace a protected read, a missed delivery and a physical return through different receivers.')
js=re.sub(r"(?m)^(\w+:\[')(\d\d) ·",lambda m:m[1]+str(int(m[2])+5).zfill(2)+' ·',js)
labels=['Joint BC','Spectrum','Aperture','Reference','Start test']
m=read('menu')
extra='';init=''
for j,(mode,k) in enumerate(zip('joint16 wave16 select16 return16 clock16'.split(),['yes5','p5','rim1','rim1','c4'])):
    assert k in m[mode]
    extra+=mode+':['+repr(f'0{j+1} · '+labels[j])+','+json.dumps(m[mode],ensure_ascii=False)+'],\n'
    init+=" if(mode==='"+mode+"')$('kind').value='"+k+"';\n"
js=js.replace('const menu={\n','const menu={\n'+extra).replace(" if(mode==='fold15')$('kind')",init+" if(mode==='fold15')$('kind')")
js=js.replace("if(['fold15','sense15'",Path('panels.js').read_text()+"if(['fold15','sense15'")
html=head+'const DATA='+json.dumps(data,separators=(',',':'))+';\nconst $='+js
assert 'src=' not in html and '<link ' not in html
Path('atlas/index.html').write_text(html)
