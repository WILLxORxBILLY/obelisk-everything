"""Build the cumulative offline atlas with six new panels."""
import json,re
from pathlib import Path
head,tail=Path('../10/atlas/index.html').read_text().split('const DATA=')
doc,js=tail.split(';\nconst $=')
data=json.loads(doc)
def load(name):return json.loads(Path('data',name+'.json').read_text())
data['paths'].update(load('paths'))
for name in ('coverage','clock','demo'):data[name+'11']=load(name)
head=head.replace('Report 10','Report 11').replace('Obelisk 10','Obelisk 11').replace('How long until the answers repeat?','How large must the clock grow?')
head=head.replace('Three fair probes share a single clock. Vary its order, change the comparisons or look just beyond a passing window.',
    'Five comparisons can force arbitrarily long cycles. Trace one interval, change the law or inspect all nineteen menus.')
js=re.sub(r"(?m)^(\w+:\[')(\d\d) ·",lambda m:m[1]+str(int(m[2])+6).zfill(2)+' ·',js)
m=load('menu')
extras=''
for j,(mode,title) in enumerate([('relay','Odd clocks'),('columns','Shared tail'),('sector','Decision'),('floor','Noise floor'),('boxes','19 menus'),('edge11','Zero budget')],1):
    extras+=mode+':['+repr('0'+str(j)+' · '+title)+','+json.dumps(m[mode],ensure_ascii=False)+'],\n'
js=js.replace('const menu={\n','const menu={\n'+extras)
js=js.replace(" if(mode==='fifth')$('kind')",""" if(mode==='relay')$('kind').value='m6r2';
 if(mode==='columns')$('kind').value='pure6';
 if(mode==='boxes')$('kind').value='v35678';
 if(mode==='floor')$('kind').value='f6';
 if(mode==='sector')$('kind').value='c1';
 if(mode==='fifth')$('kind')""")
js=js.replace(" if(['fifth','sixteen'",Path('panels.js').read_text()+" if(['fifth','sixteen'")
html=head+'const DATA='+json.dumps(data,separators=(',',':'))+';\nconst $='+js
assert 'src=' not in html and '<link ' not in html
Path('atlas/index.html').write_text(html)
