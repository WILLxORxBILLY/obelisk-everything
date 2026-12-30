"""Embed the five new panels and the complete earlier atlas."""
import json,re
from pathlib import Path
head,tail=Path('../08/atlas/index.html').read_text().split('const DATA=')
doc,js=tail.split(';\nconst $=')
data=json.loads(doc)
def load(name):return json.loads(Path('data',name+'.json').read_text())
data['paths'].update(load('paths'))
for name in ('counts','demo','decisions','rays','histories'):data[name+'9']=load(name)
head=head.replace('Report 08','Report 09').replace('Obelisk 08','Obelisk 09').replace('Where does a computation begin?','How few probes suffice?')
head=head.replace('One public entrance at every date. Test a private start, an early exit and a proposed return.',
    'One exceptional comparison can force an entire computation. Try removing a test, changing the menu or capping the recorder.')
head=head.replace('nth-child(n+5)','nth-child(n+6)').replace('nth-child(-n+4)','nth-child(-n+5)')
js=re.sub(r"(?m)^(\w+:\[')(\d\d) ·",lambda m:m[1]+str(int(m[2])+5).zfill(2)+' ·',js)
js=js.replace("const menu={","""const menu={
mux:['01 · One comparison',{ok:'Both transfers',removed:'Remove first transfer',slip:'Undo slips one tick'}],
tiny:['02 · Small menus',{mediated:'Three names · feasible',blocked:'Three names · conflict',alternating:'Two names · alternate',turn:'Two steps · quarter turn'}],
cost9:['03 · Probe budget',{single:'One step · input 5',direct:'Six steps · input 0'}],
rays:['04 · Finite recorder',{'3':'Three points','4':'Four points','5':'Five points','7':'Seven points'}],
spell:['05 · Occurrences',{'2':'Rank two','4':'Rank four'}],""")
js=js.replace(" if(mode==='sync')$('kind')"," if(mode==='rays')$('kind').value='5';\n if(mode==='spell')$('kind').value='4';\n if(mode==='sync')$('kind')")
js=js.replace("value=mode==='sync'?3:", "value=mode==='mux'?1:mode==='spell'?7:mode==='rays'?5:mode==='sync'?3:")
js=js.replace(" if(mode==='sync'){",Path('panels.js').read_text()+" if(mode==='sync'){")
html=head+'const DATA='+json.dumps(data,separators=(',',':'))+';\nconst $='+js
assert 'src=' not in html and '<link ' not in html
Path('atlas/index.html').write_text(html)
