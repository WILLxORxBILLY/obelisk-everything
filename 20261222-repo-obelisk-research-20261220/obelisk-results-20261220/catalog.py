from pathlib import Path
import os,re,csv,json,hashlib,collections,glob,html,gzip
from urllib.parse import unquote
W=Path.cwd().parent;D=W.parent;V=D/'obelisk-v7';H=Path.home();A=H/'ArkenOS/obelisk-v7-ship';L=W/'local-paper-packages-2026-12-19';G=W/'codex-grand-synthesis/catalog';F=D/'obelisk-frontier';U=A/'palomar/.work'
def digest(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def norm(s):return ' '.join(str(s).split())
def clean(t):
 t=re.sub(r'\[([^\]]+)\]\([^)]*\)',r'\1',t)
 return norm(t.replace('**','').replace('`',''))
def split(t,pat):
 ms=list(re.finditer(pat,t,re.M))
 for i,m in enumerate(ms):yield m,t[m.end():ms[i+1].start() if i+1<len(ms) else len(t)],1+t.count('\n',0,m.start())
def tab(p):return list(csv.DictReader(open(p,encoding='utf-8-sig'),delimiter=',' if p.suffix=='.csv' else '\t'))
R=[]
def add(group,k,title,claim,status,scope,p,line=1,also=''):
 p=Path(p)
 assert p.is_file(),p
 R.append([group,str(k),clean(title),clean(claim),norm(status),clean(scope),str(p),int(line),str(also)])
def save(p,rows,keys):
 with open(p,'w',encoding='utf-8-sig') as f:
  w=csv.writer(f);w.writerow(keys.split());w.writerows(rows)
keys='collection id title statement evidence scope source line companion'
checks=[]
papers=[]
for i,p in enumerate(sorted(x for x in (A/'papers').glob('*') if x.is_dir())+sorted(L.glob('paper-*')),1):
 if not p.is_dir():continue
 t=p/(p.name+'.tex' if i<=9 else 'main.tex');pdf=A/'pdfs'/(p.name+'.pdf') if i<=9 else p/'main.pdf'
 s=t.read_text();ab=re.search(r'\\begin\{abstract\}(.*?)\\end\{abstract\}',s,re.S)
 assert ab
 code='M%02d'%i
 papers.append((code,t,pdf))
 for q in [t,pdf]:
  if q.exists():checks.append([code,str(q),digest(q),'present' if q==t else ('PDF header' if q.read_bytes().startswith(b'%PDF') else 'unexpected')])
  else:checks.append([code,str(q),'','missing'])
 if (p/'SHA256SUMS').exists():
  for l in (p/'SHA256SUMS').read_text().splitlines():
   if not l.strip():continue
   h,n=l.split(None,1);q=p/n.lstrip('*')
   val=digest(q) if q.is_file() else ''
   checks.append([code,str(q),val,'match' if val==h else 'mismatch'])
 for src in sorted(p.glob('*.tex')):
  if src.name.endswith('isit.tex'):continue
  data=re.sub(r'(?m)(?<!\\)%.*','',src.read_text())
  for j,m in enumerate(re.finditer(r'\\begin\{(theorem|thm|prop|proposition|corollary|cor|lemma|lem|conj|conjecture|claim|question|problem|observation|example|result)\*?\}(?:\[([^\n]*?)\])?(.*?)\\end\{\1\*?\}',data,re.S),1):
   body=re.sub(r'\\label\{[^}]*\}','',m[3])
   add('Manuscript statements',code+'.'+src.stem+'.'+str(j),m[2] or p.name,body,m[1],'Source LaTeX. Read with the manuscript assumptions and audit.',src,1+data.count('\n',0,m.start()),pdf if pdf.exists() else t)
save('checks.csv',checks,'id file sha256 result')
print([(c,t.parent.name,pdf.exists()) for c,t,pdf in papers],collections.Counter(x[-1] for x in checks))
p=W/'tonight-theorems/Theorems.csv'
for n,x in enumerate(tab(p),2):
 url=x['url'].split('#')[0];q=Path(unquote(url));q=q if q.is_file() else p
 ln=int(x['url'].split('#L')[-1]) if q!=p and '#L' in x['url'] and x['url'].split('#L')[-1].isdigit() else n if q==p else 1
 add('December register',x['id'],x['title'],x['claim'],x['novelty']+' · '+x['status'],x['limit']+' '+x['why']+' '+x['evidence']+' '+x['source'],q,ln,p)
p=V/'THEORY.md'
for m,b,n in split(p.read_text(),r'^\*\*(C\d+\w*)\. ([\s\S]*?)\*\*'):
 b=re.split(r'\n(?:---|##|\*\*C\d+\.)',b)[0]
 label=re.search(r'\*\*(NEW|JOIN|CITED|CLASSICAL)',b)
 add('Theory',m[1],m[2],b,'NEW' if m[1]=='C105' else label[1] if label else 'read source','Chapter classification at the time. Some numbers changed across drafts.',p,n)
p=V/'research/codex-studies/README.md'
for m,b,n in split(p.read_text(),r'^### (.+)'):
 if '*What it shows.*' not in b:continue
 before,after=b.split('*What it shows.*',1);cl,_,scope=after.partition('*What it assumes.*')
 add('Study reviews','R'+str(n),m[1],cl,'review',scope.split('\n##')[0].split('*Lean')[0][:1800],p,n)
p=V/'research/codex-studies/prior-art-2026-12-11/Across-sessions.md'
for m,b,n in split(p.read_text(),r'^\*\*([ARSP]\d+) · (.+?)\*\* *$'):
 add('Earlier searches',m[1],m[2],b.split('\n##')[0],{'A':'reported search','S':'bounded search','P':'unreviewed lead','R':'related search'}[m[1][0]],'Historical comparison only',p,n)
p=W/'theorem-audit-2026-12-12/families.txt'
for n,l in enumerate(p.read_text().splitlines(),1):
 area,title,status,claim,file,ids=l.split('|')
 add('December audit','D'+str(n),title,claim,status,area+' · '+file,p,n)
p=G/'Theorems.tsv'
for n,x in enumerate(tab(p),2):
 add('Grand synthesis',x['id'],x['title'],x['statement'],'source tier '+x['evidence_tier'],x['premises']+' · '+x['dropped_premise_counterexample']+' · '+x['primary_artifact'],p,n,G.parent/'README.md')
p=G/'Compositions.tsv'
for n,x in enumerate(tab(p),2):
 add('Compositions','J'+x['comp_id'],x['title'],x['composed_result']+' '+x['join_equation_or_mechanism'],'synthesis',x['added_join_premise']+' · '+x['obstruction_if_premise_dropped']+' · '+x['lean_anchor'],p,n)
p=F/'LEDGER.md'
for n,l in enumerate(p.read_text().splitlines()[2:],3):
 if l.startswith('|'):
  x=[u.strip() for u in l[1:-1].split(' | ')]
  add('Frontier','L'+str(n),x[1],' | '.join(x[2:-3]),x[-3],' · '.join(x[-2:]),p,n)
p=V/'STATUS.md'
for m,b,n in split(p.read_text(),r'^\*\*(.*?)\*\*'):
 add('Status notes','V'+str(n),m[1],b.split('\n##')[0],'status at checkpoint','Read later work alongside these entries.',p,n)
p=D/'obelisk-v6/audit-8d-2026-12-18/THEOREMS_LEDGER.md'
master=p.parent/'data/theorems_master.json'
byid={x['formulation_id']:x for x in json.load(master.open())['formulations'] if x.get('formulation_id')}
for n,l in enumerate(p.read_text().splitlines(),1):
 if l.startswith('| `batch_'):
  x=l.strip(' |').replace('`','').split(' | ')
  if len(x)>=7:add('Eight-day audit',x[0],x[4],byid[x[0]]['informal_statement'],x[3],x[2]+' · '+str(byid[x[0]]['witness_or_counterexample'] or 'See formulation and dependencies in the companion index.'),p,n,master)
for p in sorted((H/'open-probs').glob('*/POST.md')):
 s=p.read_text();add('Open problem drafts',p.parent.name[:14],p.parent.name,s[:1600],'draft','Companion work. Open question and achieved scope can differ.',p)
for p in sorted((A/'verification').glob('*.md'))+sorted((D/'obelisk-week-rundown-2026-12-16/verification').glob('dec18*.md')):
 for m,b,n in split(p.read_text(),r'^#{2,3} (.+)'):
  if len(b.strip())<30:continue
  add('Referee notes',p.stem[:20]+'-'+str(n),m[1],b[:1700],'review at snapshot',p.stem,p,n)
save('records.csv',R,keys)
print(collections.Counter(r[0] for r in R))
