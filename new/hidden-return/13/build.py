"""Assemble the offline atlas with the prior studies intact."""
from pathlib import Path
import json,re
from pairs import read
head,body=Path('../12/atlas/index.html').read_text().split('const DATA=')
old,js=body.split(';\nconst $=')
data=json.loads(old);data['paths'].update(read('paths'))
for n in ['demo','service','region','support']:data[n+'13']=read(n)
head=head.replace('Report 12','Report 13').replace('Obelisk 12','Obelisk 13').replace('Which rates can a clock realize?','What actually came back?')
head=head.replace('Follow a pair of signs across a moving window. Test the gaps between feasible rates or see why one family needs a common clock of 24.','Follow a reversible contact, look inside the return, then price the receipt that verifies it. Switch experiments to test the exact region of feasible observations.')
js=re.sub(r"(?m)^(\w+:\[')(\d\d) ·",lambda m:m[1]+str(int(m[2])+6).zfill(2)+' ·',js)
labels=['Contact','Return receipt','Noisy evidence','Observable region','Endpoint rank','Lag obstruction']
m=read('menu')
extra='';init=''
for j,(mode,k) in enumerate(zip('echo13 token13 loss13 overlap13 rank13 lag13'.split(),['w1s1e0','h7l2s1','r4','u14','k0p9','u2'])):
    assert k in m[mode]
    extra+=mode+':['+repr(f'0{j+1} · '+labels[j])+','+json.dumps(m[mode],ensure_ascii=False)+'],\n'
    init+=" if(mode==='"+mode+"')$('kind').value='"+k+"';\n"
js=js.replace('const menu={\n','const menu={\n'+extra).replace(" if(mode==='tiles')$('kind')",init+" if(mode==='tiles')$('kind')")
js=js.replace(" if(['tiles','window'",Path('panels.js').read_text()+" if(['tiles','window'")
html=head+'const DATA='+json.dumps(data,separators=(',',':'))+';\nconst $='+js
assert 'src=' not in html and '<link ' not in html
Path('atlas/index.html').write_text(html)
