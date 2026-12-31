"""Assemble the offline atlas with the prior studies intact."""
from pathlib import Path
import json,re
from phase import read
head,body=Path('../14/atlas/index.html').read_text().split('const DATA=')
old,js=body.split(';\nconst $=')
data=json.loads(old);data['paths'].update(read('paths'))
for n in ['demo','walk','margin','phase','lifts']:data[n+'15']=read(n)
head=head.replace('Report 14','Report 15').replace('Obelisk 14','Obelisk 15').replace('When does a return count?','What survives the last tick?').replace('Follow a private point through a wait and its attempted undo. Compare the evidence needed for restoration, for event order and for a finite predictor.','Follow two hidden mass tables, sample their endpoint profiles and test which future questions one last reading can answer.')
js=js.replace('260/n','(n>14?430:260)/n')
js=re.sub(r"(?m)^(\w+:\[')(\d\d) ·",lambda m:m[1]+str(int(m[2])+5).zfill(2)+' ·',js)
labels=['PairFold','Tap design','Last tick','State cost','Three probes']
m=read('menu')
extra='';init=''
for j,(mode,k) in enumerate(zip('fold15 sense15 alias15 state15 phase15'.split(),['s4120','installed604','q601','u604','hard5'])):
    assert k in m[mode]
    extra+=mode+':['+repr(f'0{j+1} · '+labels[j])+','+json.dumps(m[mode],ensure_ascii=False)+'],\n'
    init+=" if(mode==='"+mode+"')$('kind').value='"+k+"';\n"
js=js.replace('const menu={\n','const menu={\n'+extra).replace(" if(mode==='return14')$('kind')",init+" if(mode==='return14')$('kind')")
js=js.replace("if(['return14','loss14'",Path('panels.js').read_text()+"if(['return14','loss14'")
html=head+'const DATA='+json.dumps(data,separators=(',',':'))+';\nconst $='+js
assert 'src=' not in html and '<link ' not in html
Path('atlas/index.html').write_text(html)
