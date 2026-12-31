"""Build the cumulative offline atlas with six new panels."""
import json,re
from pathlib import Path
head,tail=Path('../09/atlas/index.html').read_text().split('const DATA=')
doc,js=tail.split(';\nconst $=')
data=json.loads(doc)
def load(name):return json.loads(Path('data',name+'.json').read_text())
data['paths'].update(load('paths'))
for name in ('summary','demo','order','limits','fifth'):data[name+'10']=load(name)
head=head.replace('Report 09','Report 10').replace('Obelisk 09','Obelisk 10').replace('How few probes suffice?','How long until the answers repeat?')
head=head.replace('One exceptional comparison can force an entire computation. Try removing a test, changing the menu or capping the recorder.',
    'Three fair probes share a single clock. Vary its order, change the comparisons or look just beyond a passing window.')
head=head.replace('nth-child(n+6)','nth-child(n+7)').replace('nth-child(-n+5)','nth-child(-n+6)').replace('nth-child(6)','nth-child(7)')
js=re.sub(r"(?m)^(\w+:\[')(\d\d) ·",lambda m:m[1]+str(int(m[2])+6).zfill(2)+' ·',js)
m=load('menu')
extras=''
for j,(mode,title) in enumerate([('fifth','Fifth step'),('sixteen','Order 16'),('radius','Hidden lag'),('clocks','Order 12'),('budget','Step menus'),('radii','Sign rays')],1):
    opts=m[mode]
    if mode=='sixteen':opts={f'p{i}':opts[f'p{i}'] for i in range(8,17)}
    extras+=mode+':['+repr('0'+str(j)+' · '+title)+','+json.dumps(opts,ensure_ascii=False)+'],\n'
js=js.replace('const menu={\n','const menu={\n'+extras)
js=js.replace(" if(mode==='rays')$('kind')",""" if(mode==='fifth')$('kind').value='all';
 if(mode==='sixteen')$('kind').value='p16';
 if(mode==='radius')$('kind').value='h2';
 if(mode==='budget')$('kind').value='free3468';
 if(mode==='rays')$('kind')""")
js=js.replace("value=mode==='mux'?1:", "value=mode==='sixteen'?4:mode==='mux'?1:")
js=js.replace(" if(mode==='mux'){",Path('panels.js').read_text()+" if(mode==='mux'){")
html=head+'const DATA='+json.dumps(data,separators=(',',':'))+';\nconst $='+js
assert 'src=' not in html and '<link ' not in html
Path('atlas/index.html').write_text(html)
