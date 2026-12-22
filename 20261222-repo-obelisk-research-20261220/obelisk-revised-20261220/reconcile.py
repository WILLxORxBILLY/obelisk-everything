exec(open('build.py').read().split("mat=read")[0])
import os
A=P('../obelisk-audit522'); arc=read('Archive',cov); todo=read('ArchiveSource',A)
assert len(arc)==147 and len(todo)==107
def digest(p):return hashlib.sha256(P(p).read_bytes()).hexdigest()
judgments={x.split('|',2)[0]:x.split('|',2)[1:] for x in P('tmp/judgement.txt').read_text().splitlines() if x.strip()}
assert len(judgments)==107
todoid={x['id']:x for x in todo}
rows=read('Library',P('.'));by={r['id']:r for r in rows}
for r in rows:r.update({'archive comparison':'','archive state':''})
for x in arc:
 r=by[x['id']];n=x['id']
 if n in todoid:
  q=todoid[n];f=A/'P35.md' if n=='P35' else P(q['source'])
  state='digest matches' if f.is_file() and digest(f)==q['sha256'] else 'check version'
  assert state=='digest matches'; r['archive state']=judgments[n][0]+' · source verified'
  r['archive comparison']=judgments[n][1]+' See '+x['comparison']+'.' if x['comparison'] else judgments[n][1]
 else:
  r['archive state']=x['action']
  r['archive comparison']=x['restored'] or x['topic']
print('archive',cnt(rows,'archive state'))
emit('Library',rows)
dirs=[r for r in read('content',cov) if r['root']==str(P.cwd().parent) and r['index']==r['matched']=='0']
files=read('Files',A);ld=read('Logs',A)
assert len(dirs)==415
gr=collections.defaultdict(list);log=collections.defaultdict(list)
for x in files:gr[x['id']].append(x)
for x in ld:log[x['id']].append(x)
out=[];seen={}
study=re.compile('quandle|entropy|orthogonal|subspace|reversible|threshold|critical binary|collision|monoton|complexity|fusion|signature|memory|operator|closed form|lower bound',re.I)
for i,d in enumerate(dirs,1):
 k=f'F{i:03d}';grp=gr[k];path=P(d['root'])/d['folder'];hs={x['sha256'] for x in grp}
 assert all(P(x['source']).is_relative_to(path) for x in grp)
 r=max(grp,key=lambda x:(bool(x['heading'])and bool(x['excerpt']),bool(study.search(x['heading'])),x['source'].lower().endswith('readme.md'),bool(x['names']),len(x['excerpt']))) if grp else {}
 h=r.get('heading','').split(' • ')[0].strip('# ') or r.get('names','') or d['folder']
 h=re.sub(r'\[([^]]+)\]\([^)]*\)',r'\1',h)
 if any(q in h for q in ['/Users','http','\\','$$','import ',chr(96),'==','{','[',']']):h=d['folder']
 h=' '.join(h.split())[:84]
 num=sum(s not in seen for s in hs);delta=sum(f['version']!='same' for f in grp)
 action='All digests also in earlier folders' if not num else 'Distinct source text. Check theorem scope.'
 if not grp:action='No extracted evidence'
 if delta:action=f'{delta} updated or additional files. Check version.'
 if k=='F010':action='U1 · new replay of the population proof'
 if k in ['F023','F050','F196']:action='U4 · common identity and moving parity'
 out.append(dict(id=k,folder=d['folder'],title=h,files=len(grp),unique=len(hs),first_here=num,logs=len(log[k]),scope=action,locator=r.get('source',''),line=r.get('line',''),lead=r.get('excerpt',''),limit=r.get('limit',''),digest=r.get('sha256','')))
 for s in hs:seen.setdefault(s,k)
print('folders',len(out),len(files),len(seen),cnt(out,'scope'))
emit('Folders',out)
data=read('register',cov)
print('index',len(data),cnt(data,'section'))
d2={r['id']:r for r in read('Additions',P('.'))}
s2={r['id']:r for r in read('Selections',P('.'))}
for r in data:
 if r['section']=='Library':
  v=by[r['id']];r.update(decision=v['current action'],wave=v['final bucket'],review=' '.join([v['archive state'],v['archive comparison']]),statement=v['statement'],scope=v['scope'])
 if r['section']=='Selections' and r['id'] in s2:
  v=s2[r['id']];r.update(decision=v['current action'],wave=v['final bucket'])
 if r['section'] in ['Restored','Selections'] and r['id'] in d2:r.update(d2[r['id']])
newmat=read('Matrix',P('.'))
oldprogram={x['id']:x for x in data if x['section']=='Programs'}
for x in newmat:
 k=x['code']
 if k not in oldprogram:
  row=dict.fromkeys(data[0],'');row.update(id=k,collection='Publication programs',section='Programs',program=k);data.append(row)
 else: row=oldprogram[k]
 names='Novelty Hardness Domain Obelisk Scoop Supersession Wait'.split()
 row.update(title=x['title'],source='Matrix.csv',line=str(int(x['rank'])+1),statement=x['formulation'],scope=x['referee finding'],evidence=x['verdict']+' · '+x['readiness'],decision=x['action'],wave=x['wave'],tags='Rank '+x['rank'],review=' · '.join(q+' '+x[q] for q in names),details='\n'.join(q+' · '+x[q+' reason'] for q in names)+'\n'+x['comparisons'])
def add(record):
 row=dict.fromkeys(data[0],'');row.update(record);data.append(row)
for x in out:add(dict(id=x['id'],collection='Folder screening',section='Folders',title=x['title'],statement=x['scope'],scope=x['limit'],evidence='Source screen',source=x['locator'],line=x['line'],tags=x['folder']))
leads=[]
for i,l in enumerate(P('tmp/studies.txt').read_text().splitlines(),1):
 if not l.strip():continue
 k,t,c,scope=l.split('|',3);r=out[int(k)-1]
 y=dict(id=f'L{i:02d}',collection='Folder findings',section='Supplement',title=t,statement=c,scope=scope,evidence='F'+k,source=r['locator'],line=r['line'],tags=r['folder'],decision='See the original study for assumptions. No independent priority credit.',wave='3' if k in ['024','019','033','149','175','393','398','408','277']else '2' if k in ['221','077','327','411']else 'A')
 add(y);leads.append(y)
emit('Leads',leads)
print('integrated',len(data),len(leads))
with open('register.csv','w',encoding='utf-8-sig',newline='')as f:
 w=csv.DictWriter(f,list(data[0]));w.writeheader();w.writerows(data)
