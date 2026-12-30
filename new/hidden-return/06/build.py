"""Extend the preserved offline instrument. No linked assets."""
from pathlib import Path
import json,re
old=Path('../05/atlas/index.html').read_text()
start,tail=old.split('const DATA=')
doc,js=tail.split(';\nconst $=')
data=json.loads(doc)
for key in ('paths','masks','clock','elapsed','lags','parity','designs'):
    data.setdefault(key,{}).update(json.loads(Path('data',key+'.json').read_text())) if key=='paths' else data.update({key:json.loads(Path('data',key+'.json').read_text())})
start=start.replace('Report 05','Report 06').replace('Obelisk 05','Obelisk 06').replace('How many seeds must survive?','What can one wait remember?')
start=start.replace('One initial draw, fixed reversible actions. Explore why a finite list of legal questions can force unbounded preparation support.',
    'Choose a first date and move the second read. A single reversible clock can check a computation at every depth.')
start=start.replace('</style>','''#topics button{border-radius:6px;font-size:12px}
#topics button:nth-child(-n+5){border-color:var(--teal);font-size:14px}
#topics button:nth-child(6){margin-left:6px}
#focus{border-top:3px solid var(--teal)}
#scene h2{line-height:1.16}
@media(max-width:560px){#topics button:nth-child(-n+5){font-size:13px}#topics{gap:4px}#topics button{padding:5px 6px}}
</style>''')
js=re.sub(r"(?m)^(\w+:\[')(\d\d) ·",lambda m:m[1]+str(int(m[2])+5).zfill(2)+' ·',js)
js=js.replace("const menu={","""const menu={
clock:['01 · One wait',{'0':'Date 0 · increment','1':'Date 1 · decrement','2':'Date 2 · zero branch','3':'Date 3 · halt'}],
mask:['02 · Two masks',{both:'Both agreements',one:'Omit the second check'}],
lag:['03 · Delay rule',{period:'Periodic from delay one',exception:'Isolate delay one',conflict:'Add a conflicting tail'}],
orbit:['04 · Shared design',{even:'Even family',odd:'Complement family',fresh:'New even turn each time'}],
batch:['05 · Batch parity',{'10p':'10 tables · even','10m':'10 tables · odd','11p':'11 tables · even','11m':'11 tables · odd','12p':'12 tables · even','12m':'12 tables · odd'}],""")
js=js.replace(" if(mode==='delay')$('kind')"," if(mode==='clock')$('kind').value='3';\n if(mode==='delay')$('kind')")
js=js.replace(" if(mode==='flag'){",Path('panels.js').read_text()+" if(mode==='flag'){")
js=js.replace('line(x-pitch,y-3,x,y-3,teal,2)','line(x-pitch/2-5,y-3,x-pitch/2+5,y-3,teal,2)').replace('return P.act[j].slice(0,4)', "return mode==='batch'?'R':P.act[j].slice(0,4)")
html=start+'const DATA='+json.dumps(data,separators=(',',':'))+';\nconst $='+js
assert 'src=' not in html and '<link ' not in html
Path('atlas/index.html').write_text(html)
