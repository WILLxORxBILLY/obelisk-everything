import re,json,gzip,base64,os
from pathlib import Path as P
src=P('../Grand150')
def load(path):return json.load(open(path))
def packed(b):return base64.b64encode(gzip.compress(b,compresslevel=4,mtime=0)).decode()
chapters=[]
def chapter(k,name,area,p,**attrs):
 chapters.append(dict(id=k,title=name,group=area,file=os.path.abspath(p),text=P(p).read_text(),**attrs))
for k,name in zip('Report Inquiry Handoff Connections Mandate Language Frontier Physical ProofReview House Evidence'.split(),['The final synthesis','Two, three, or six requests','One record at 98, 100, 102 bits','Where the reductions meet','Every request, in order','The language and A1/A2','Reversible and quantum memory','Physical tests','Independent proof review','The Observatory Grand Plan','Evidence and limitations']):
 chapter(k,name,'Final report',k+'.md')
for k in ['Grand','Foundations','Science','Machine','Return','Updates','Evidence']:
 p=src/(k+'.md')
 chapter('old'+k,p.read_text().splitlines()[0].strip('# '),'Earlier edition',p)
rows=load('end.json')['rows'];audit=load('timeline.json')
prior=load('../ActiveObservatory/scope.json')['rows']
ledger=['# Source register','', 'Reader limits apply to the prior edition. New closing positions are in the separate extensions.','', '|Source|History|Appearances|Unavailable in timeline|Last reader statement|','|---|---|---:|---:|---|']
for a in audit:
 k=str(a['n']);p=src/'notes'/(k+'.md')
 ext=P('end-'+k)
 s=P('src/'+k).read_bytes()+(ext.read_bytes() if ext.exists() else b'')
 n=a['cases']
 matches=list(re.finditer(rb'(?m)^(\d+) ((?:[LH]\d+|\d+\.\d+)\.\d+) (U|A|C|user|assistant) ',s))
 assert len(matches)==n and all(int(m[1])==j+1 for j,m in enumerate(matches))
 whole=[(m[2].decode(),m[3].decode(),s[m.end():matches[j+1].start() if j+1<n else len(s)].decode().rstrip())for j,m in enumerate(matches)]
 grp='Codex' if k.isdigit()else 'Hermes'if k[0]=='H'else 'Letta'
 title=(rows[int(k)-1]['title']if k.isdigit() else re.sub('^#? *'+k+'[ ·–—-]*','',p.read_text().splitlines()[0]))[:112]
 links=[f'[Source report]({p})',f'[Timeline](traces/{k}.obl)']
 if k.isdigit():
  r=rows[int(k)-1];b=prior[int(k)-1]['prior']
  links.append("[Original session](codex://threads/"+r['id']+')')
  if b:links.extend([f'[Study {b}](../Grand150/return/{b}.obl)',f'[New handoff](native/{b}.obl)'])
 if (src/'cases'/(k+'.obl')).exists():links.append(f'[Illustration](../Grand150/cases/{k}.obl)')
 if ext.exists():links.append(f'[Closing extension]({ext})')
 chapter(k,k+' · '+title,grp,p,raw=packed(json.dumps(whole,ensure_ascii=False).encode()),count=n,links=' · '.join(links),masked=a['omitted'])
 end=p.read_text().strip().splitlines()[-1].replace('|','/')
 ledger.append(f'|[{k}]({p})|'+title.replace('|','/')+f'|{n}|{a["omitted"]}|{end}|')
P('Register.md').write_text('\n'.join(ledger))
data=json.dumps(chapters,ensure_ascii=False,separators=(',',':')).replace('<',r'\u003c')
P('index.html').write_text(P('book.html').read_text().replace('BOOKDATA',data))
print(len(chapters),sum(x['cases']for x in audit))
