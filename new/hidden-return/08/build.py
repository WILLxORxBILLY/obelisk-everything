"""Extend the cumulative offline atlas. No data requests at runtime."""
from pathlib import Path
import json,re
head,tail=Path('../07/atlas/index.html').read_text().split('const DATA=')
doc,js=tail.split(';\nconst $=')
data=json.loads(doc)
def load(name):return json.loads(Path('data',name+'.json').read_text())
data['paths'].update(load('paths'))
for name in ('device','sync','drain','age','frequency','order'):data[name+'8']=load(name)
head=head.replace('Report 07','Report 08').replace('Obelisk 07','Obelisk 08').replace('Can every finite test pass?','Where does a computation begin?')
head=head.replace('One recurrent entrance, one wait, two releases. Close a finite window and see exactly where its answers change.',
    'One public entrance at every date. Test a private start, an early exit and a proposed return.')
head=head.replace('nth-child(n+6)','nth-child(n+5)').replace('</style>','''#topics button:nth-child(n+5){font-size:12px;padding-inline:6px}
#topics button:nth-child(-n+4){border-width:2px}
#price{font-size:clamp(23px,2.2vw,30px)}#chart svg{max-height:265px}
#scene b{font-feature-settings:"tnum"}
@media(max-width:560px){#scene{padding:10px}#scene #chart{margin-top:5px}#topics button{font-size:12px}}
</style>''')
js=re.sub(r"(?m)^(\w+:\[')(\d\d) ·",lambda m:m[1]+str(int(m[2])+4).zfill(2)+' ·',js)
js=js.replace("const menu={","""const menu={
sync:['01 · Private start',{'0':'Mark at date 0','1':'Mark at date 1','2':'Mark at date 2','3':'Mark at date 3'}],
drain:['02 · Early exit',{bad4:'Leak · count 4',ok4:'Honest · count 4',bad2:'Leak · count 2',ok2:'Honest · count 2',bad6:'Leak · count 6',ok6:'Honest · count 6'}],
freq:['03 · Fixed input',{'4':'Target 1/4','6':'Target 1/6','8':'Target 1/8',apart:'Drop balance',tied:'Drop cross test'}],
age:['04 · Reset',{halt:'Halt at date 3',loop:'No halt · period 5',long:'No halt · period 9',reset:'False reset · period 6'}],""")
js=js.replace(" if(['echo','seam'].includes(mode))"," if(mode==='sync')$('kind').value='1';\n if(['echo','seam'].includes(mode))")
js=js.replace("value=mode==='echo'?5:", "value=mode==='sync'?3:mode==='drain'?4:mode==='echo'?5:")
js=js.replace(" if(mode==='echo'){",Path('panels.js').read_text()+" if(mode==='echo'){")
html=head+'const DATA='+json.dumps(data,separators=(',',':'))+';\nconst $='+js
assert 'src=' not in html and '<link ' not in html
Path('atlas/index.html').write_text(html)
