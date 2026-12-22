import json,re,os,hashlib
from pathlib import Path as P
home=P('../Observatory-01a289a3')
old=(home/'index.html').read_text().split('const [L,D,R]=')[1].split(',by=id=>')[0]
_,docs,R=json.loads(old)
def fix(s):
 return re.sub(r'\]\((<?)(?!<|#|\.{2}/|/|https?:|codex:|file:|mailto:)([^()\n<>]+)(>?)\)',lambda m:']('+m[1]+str(home)+'/'+m[2]+m[3]+')',s)
for d in docs.values():
 if not d['file'].startswith('../'):d['file']=str(home/d['file'])
 d['s']=fix(d['s'])
d={}
def add(k,n):
 f=P(k+'.md')
 if f.exists():d[k]=dict(group='00   Grand Plan  ·  62',title=n,file=str(f),s=f.read_text())
for k,t in [('Grand62','The continuing encounter'),('Proof62','The composition theorem'),('Words62','Language and machinery'),('Fields62','Time, fields and measurement'),('Science62','Discovery and proof'),('Method62','What was verified')]:add(k,t)
L=json.load(open('lineage.json'))
turns=json.load(open('turns.json'));times=json.load(open('timeline.json'));a=json.load(open('proofs.json'))
for i,r in enumerate(L['records'],1):
 r['n']=sum(r['counts'].values());r['path']='sessions/'+r['id']+'.js'
 f=P(f'studies/{i}.md');p=f.with_suffix('.obl')
 if not f.exists() or not p.exists():continue
 m=f.read_text();src=p.read_text()
 r['code']=src
 r['derived']=next((z for z in json.load(open('derived.json'))if z['n']==i),None)
 r['repair']=next((z for z in json.load(open('repairs.json'))if z['n']==i),None)
 r['proof']=next((z for z in a if z['n']==i),None)
 d['S'+str(i)]=dict(group='00   Individual session studies',title=f'{i:02}  {r["name"]}',file=str(f),s=m)
D={**d,**docs}
layout=(home/'layout.html').read_text()
layout=layout.replace('read/Main','read/Grand62',1).replace('||D.Main','||D.Grand62').replace('id="navtop">','id="navtop"><a href="#read/Grand62">Grand Plan · 62</a><a href="#desk">Session evidence</a>').replace('const [L,D,R]','const [L,D,R,T,H]').replace("if(mode==='lab')","if(mode==='desk')return desk();if(mode==='lab')").replace('async function route()',P('desk.js').read_text()+'\nasync function route()').replace("+md(c.s)+(n?", "+md(c.s)+(/^S[0-9]+$/.test(key)?study(Number(key.slice(1))):'')+(n?").replace("let a=i&&+i>0?", "let a=i&&i.startsWith('m')?Number(i.slice(1))-1:i&&+i>0?")
layout=layout.replace('Counts are local public messages','Counts are local public messages').replace('<a href="codex://threads/',"""<a href="#read/S'+(L.records.indexOf(r)+1)+'">Study and proof</a> · <a href="codex://threads/""")
layout=layout.replace('</style>',P('extra.css').read_text()+'</style>')
P('index.html').write_text(layout.replace('/*DATA*/',json.dumps([L,D,R,turns,times],ensure_ascii=False,separators=(',',':')).replace('<',r'\u003c')))
print(len(d),len(D),len(a))
