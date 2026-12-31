"""Assemble the offline atlas with the prior studies intact."""
from pathlib import Path
import json,re
from edge import read
head,body=Path('../13/atlas/index.html').read_text().split('const DATA=')
old,js=body.split(';\nconst $=')
data=json.loads(old);data['paths'].update(read('paths'))
for n in ['demo','receipts','face','filters','decay','windows']:data[n+'14']=read(n)
head=head.replace('Report 13','Report 14').replace('Obelisk 13','Obelisk 14').replace('What actually came back?','When does a return count?').replace('Follow a reversible contact, look inside the return, then price the receipt that verifies it. Switch experiments to test the exact region of feasible observations.','Follow a private point through a wait and its attempted undo. Compare the evidence needed for restoration, for event order and for a finite predictor.')
js=re.sub(r"(?m)^(\w+:\[')(\d\d) ·",lambda m:m[1]+str(int(m[2])+5).zfill(2)+' ·',js)
labels=['Active return','Order loss','Branching support','Window error','Eleven recipes']
m=read('menu')
extra='';init=''
for j,(mode,k) in enumerate(zip('return14 loss14 modes14 decay14 face14'.split(),['w1100','s0','good','h4','r4v0'])):
    assert k in m[mode]
    extra+=mode+':['+repr(f'0{j+1} · '+labels[j])+','+json.dumps(m[mode],ensure_ascii=False)+'],\n'
    init+=" if(mode==='"+mode+"')$('kind').value='"+k+"';\n"
js=js.replace('const menu={\n','const menu={\n'+extra).replace(" if(mode==='echo13')$('kind')",init+" if(mode==='echo13')$('kind')")
js=js.replace(" if(['echo13','token13'",Path('panels.js').read_text()+" if(['echo13','token13'")
html=head+'const DATA='+json.dumps(data,separators=(',',':'))+';\nconst $='+js
assert 'src=' not in html and '<link ' not in html
Path('atlas/index.html').write_text(html)
