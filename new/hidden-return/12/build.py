"""Embed seven new experiments and update the earlier mask index."""
import json,re
from pathlib import Path
head,tail=Path('../11/atlas/index.html').read_text().split('const DATA=')
doc,js=tail.split(';\nconst $=')
data=json.loads(doc)
def load(name):return json.loads(Path('data',name+'.json').read_text())
data['paths'].update(load('paths'))
for name in ('density','examples','drift','boundary','demo'):data[name+'12']=load(name)
head=head.replace('Report 11','Report 12').replace('Obelisk 11','Obelisk 12').replace('How large must the clock grow?','Which rates can a clock realize?')
head=head.replace('Five comparisons can force arbitrarily long cycles. Trace one interval, change the law or inspect all nineteen menus.',
    'Follow a pair of signs across a moving window. Test the gaps between feasible rates or see why one family needs a common clock of 24.')
js=re.sub(r"(?m)^(\w+:\[')(\d\d) ·",lambda m:m[1]+str(int(m[2])+7).zfill(2)+' ·',js)
m=load('menu')
extras=''
for j,(mode,title) in enumerate([('tiles','Reciprocal rates'),('window','Forbidden gaps'),('bias','Skew and parity'),('extent','Repeat interval'),('cap','82 inequalities'),('common','Why 24?'),('outside','Beyond the test')],1):
    extras+=mode+':['+repr('0'+str(j)+' · '+title)+','+json.dumps(m[mode],ensure_ascii=False)+'],\n'
js=js.replace('const menu={\n','const menu={\n'+extras)
js=js.replace(" if(mode==='relay')$('kind')",""" if(mode==='tiles')$('kind').value='p6a3';
 if(mode==='window')$('kind').value='h6';
 if(mode==='extent')$('kind').value='e5';
 if(mode==='bias')$('kind').value='a5';
 if(mode==='common')$('kind').value='r22';
 if(mode==='cap')$('kind').value='v22a0';
 if(mode==='relay')$('kind')""")
js=js.replace('unbounded=!!book.sweep[d.mask]','unbounded=!!book.sweep[d.mask]||a.template==="34678"')
js=js.replace('The growing-clock construction applies to eleven menus.','The two constructions now force growing clocks on fifteen menus.')
js=js.replace(" if(['relay','columns'",Path('panels.js').read_text()+" if(['relay','columns'")
html=head+'const DATA='+json.dumps(data,separators=(',',':'))+';\nconst $='+js
assert 'src=' not in html and '<link ' not in html
Path('atlas/index.html').write_text(html)
