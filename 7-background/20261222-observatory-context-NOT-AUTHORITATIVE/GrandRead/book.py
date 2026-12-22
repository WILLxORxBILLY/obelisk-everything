import re,json,gzip,base64,os
from pathlib import Path as P
src=P('../Grand150')
def load(path):return json.load(open(path))
def packed(b):return base64.b64encode(gzip.compress(b,compresslevel=4,mtime=0)).decode()
chapters=[]
def chapter(k,name,area,p,**attrs):
 chapters.append(dict(id=k,title=name,group=area,file=os.path.abspath(p),text=P(p).read_text(),**attrs))
from source import *
ref=P('../GrandFinal')
for k in 'Synthesis Return Duties Foundations2 Integration Language2 Research2 Downloads Acquisition Review Verification'.split():
 p=P(k+'.md')
 if p.exists():chapter(k,p.read_text().splitlines()[0].strip('# '),'Final report',p)
chapter('MandateSource','Grand Plan · Original program and decision record','Earlier edition',P('../house-29203/Grand-Plan.md'))
chapters[-1]['text']=chapters[-1]['text'].replace('](#','](index.html#')
for k in 'Report Inquiry Handoff Connections Mandate Language Frontier Physical ProofReview House Evidence'.split():
 p=ref/(k+'.md')
 chapter(k,p.read_text().splitlines()[0].strip('# '),'Earlier edition',p)
for k in ['Grand','Foundations','Science','Machine','Return','Updates','Evidence']:
 p=src/(k+'.md')
 chapter('old'+k,p.read_text().splitlines()[0].strip('# '),'Earlier edition',p)
rows=A;audit=load('timeline.json');prior=load('../ActiveObservatory/scope.json')['rows']
ledger=['# Source register','','|ID|Source|Positions|Excluded|Restored Codex bodies|Pages|','|---|---|---:|---:|---:|---:|']
certs={x['id']:x for x in load('coverage.json')}
for a in audit:
 k=str(a['n']);p=P('notes')/(k+'.md')
 if not p.exists():continue
 n=a['cases'];t=whole(k);assert n==len(t)
 grp='Codex' if k.isdigit()else 'Hermes'if k[0]=='H'else 'Letta'
 title=(rows[int(k)-1]['title']if k.isdigit() else re.sub('^#? *'+k+'[ ·–—-]*','',p.read_text().splitlines()[0]))[:112]
 links=[f'[Source report]({p})',f'[Timeline](traces/{k}.obl)']
 if k.isdigit():
  r=rows[int(k)-1];b=prior[int(k)-1]['prior']
  links.append("[Original session](codex://threads/"+r['id']+')')
  if b:links.extend([f'[Study {b}](../Grand150/return/{b}.obl)',f'[New handoff](../GrandFinal/native/{b}.obl)'])
 if (src/'cases'/(k+'.obl')).exists():links.append(f'[Illustration](../Grand150/cases/{k}.obl)')
 chapter(k,k+' · '+title,grp,p,raw=packed(json.dumps(t,ensure_ascii=False).encode()),count=n,links=' · '.join(links),masked=a['omitted'])
 chapters[-1]['text']=re.sub(r'(?m)^(?:Pages |Supplement )[0-9a-f ,·.-]+$','',chapters[-1]['text'])
 r=sum(x[-1]=='restored'for x in D[k]['rows'])
 ledger.append(f'|[{k}]({p})|'+title.replace('|','/')+f'|{n}|{a["omitted"]}|{r}|{certs.get(k,{}).get("pages",0)}|')
from page import pages
ledger+=['','## Additional transcript witnesses','','These records overlap. Page numbers describe blocks of the exported text. C entries come from conversations-000.zip. The D35 record is the complete local continuation.','','|ID|Location in source|Characters|Pages|','|---|---|---:|---:|']
for k,(name,n,h) in {**load('downloads/extra.json'), **load('downloads/extended.json')}.items():
 p=P('notes')/(k+'.md')
 if not p.exists():continue
 t=pages(k)
 assert sha(''.join(t))==h
 title=p.read_text().splitlines()[0].strip('# ')
 links=f'[Reader report]({p}) · [Source map](downloads/extra.json) · [PDF and text sources](downloads/extended.json)'
 origin=P(name.split("::")[0])
 if not origin.is_absolute():origin=P.home()/'Downloads'/origin
 if origin.exists():links+=f' · [Original source]({origin.as_uri()[7:]})'
 chapter(k,title,'Downloads',p,raw=packed(json.dumps([[f'Page {i+1}','text',b]for i,b in enumerate(t)],ensure_ascii=False).encode()),count=len(t),links=links,masked=0)
 chapters[-1]['text']=re.sub(r'(?m)^Pages [0-9a-f ,·.-]+$','',chapters[-1]['text'])
 ledger.append(f'|[{k}]({p})|'+name.replace('|','/').replace('::',' → ')+f'|{n:,}|{len(t)}|')
P('Register.md').write_text('\n'.join(ledger))
chapter('Register','Source register','Final report','Register.md')
data=json.dumps(chapters,ensure_ascii=False,separators=(',',':')).replace('<',r'\u003c')
P('index.html').write_text(P('book.html').read_text().replace('BOOKDATA',data))
print(len(chapters),sum(x['cases']for x in audit))
b=P('index.html');s=b.read_text()
stuff='const policies='+json.dumps([load(f+'.json')for f in ['visible','fronts','silent']],separators=(',',':'))+';\n'+P('replay-ui.js').read_text()
s=s.replace('function view(){',stuff+'\nfunction view(){').replace("if(d.id==='Inquiry')lab(a)","if(d.id==='Inquiry')lab(a);if(d.id==='Duties')receiverLab(a)")
s=s.replace('What an encounter must leave behind','The cost of continuing').replace('</style>','fieldset{border:0;margin:1em 0;padding:0}fieldset input{width:auto}fieldset label{margin-right:1em}#answer{overflow:auto}#answer table{font-size:.85em}.row select{max-width:100%}</style>')
b.write_text(s)
s=b.read_text().replace('function view(){','const paths3d='+P('projection.json').read_text()+';\n'+P('field-ui.js').read_text()+'\nfunction view(){').replace("if(d.id==='Duties')receiverLab(a)","if(d.id==='Duties')receiverLab(a);if(d.id==='Downloads')fieldLab(a)")
b.write_text(s)
s=b.read_text().replace('function view(){','const fourData='+json.dumps(load('four.json')['profiles'])+';\n'+P('four-ui.js').read_text()+'\nfunction view(){').replace("if(d.id==='Downloads')fieldLab(a)","if(d.id==='Downloads')fieldLab(a);if(d.id==='Return')fourLab(a)")
b.write_text(s)
