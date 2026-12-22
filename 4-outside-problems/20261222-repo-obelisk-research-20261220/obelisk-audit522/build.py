from summary import *
R=W/'obelisk-revised-20261220'
reg=read(C/'register.csv');sel=read(C/'Selections.csv');matrix=read(R/'Matrix.csv')
def row(**kw):return {k:str(kw.get(k,''))for k in reg[0]}
prior={}
for l in Path('prior.txt').read_text().splitlines():
 keys,url,t,scope=l.split('|')
 for k in keys.split():prior[k]=f'{scope}\n[{t}](https://arxiv.org/abs/{url})'
prior["F411"]="The switching interpretation has classical antecedents. No exact comparison for the 256 minimum is established.\n[Two-graphs](https://aeb.win.tue.nl/drg/graphs/twographs.html)"
prior["F398"]="Reversible automata provide prior context. Compare horizon, readout and allowed preparations before claiming the recurrence.\n[Foundations of reversible computation](https://www.cs.unibo.it/~lanese/newpublications/fulltext/COSTrevBook-foundations.pdf#page=19)"
prior['F004']='Graph coloring is a classical zero-error coding tool. Distinguish the late menu, observation rights and exact study counts.\n[Decoder side information](https://scl.ece.ucsb.edu/sites/default/files/publications/d03_3_0.pdf#page=2)'
def meta(x):
 if x['id'] in prior:x['details']=prior[x['id']]
 return x
archive=[];judges={l.split('|')[0]:l.split('|')[1:]for l in Path('judgement.txt').read_text().splitlines()}
for x in read('ArchiveSource.csv'):
 k=x['id'];status,why=judges[k]
 archive.append(meta(row(collection='Archive review',id=k,title=x['title'],statement=x['statement'],source=x['source'],line=x['line'],section='Archive audit',evidence=status,scope=why,decision='Compare '+x['comparison'] if x['comparison'] else '',review=x['sha256'],tags='Prior work linked' if k in prior else 'No independent priority decision')))
for x in reg:
 if x['section']=='Library' and x['id'] in judges:
  y=next(t for t in archive if t['id']==x['id'])
  if y['source']!=x['source']:x.update(companion=x['source'],source=y['source'],line='1')
  st,nt=judges[x['id']];x.update(decision=st+' · '+nt,wave='')
 if x['section']=='Programs':x['section']='Earlier ranking'
programs=[]
for x in matrix:
 k=x['code']
 m='   '.join(t+' '+x[t]for t in ['Novelty','Hardness','Domain','Obelisk','Scoop','Supersession','Wait'])
 programs.append(row(collection='Revised publication matrix',id=k,title=x['title'],evidence=x['verdict'],statement=x['formulation']or x['evidence'],scope=x['referee finding'],source=Path.cwd()/'Matrix.csv',line=int(x['rank'])+1,section='Programs',wave=x['wave'],tags='Rank '+x['rank']+' · '+x['sources'],decision=x['action'],review=m,details='\n'.join([t.split(' reason')[0]+' · '+x[t]for t in x if t.endswith(' reason')]+[x['comparisons']]),program=k))
routes={}
for l in Path('route.txt').read_text().splitlines():
 ids,title,limit=l.split('|')
 for part in ids.split():
  js=list(map(int,part.split('-')))
  for i in range(js[0],js[-1]+1):routes[i]=(title,limit)
deltas=[];custom={}
for i,l in enumerate(Path('studies.txt').read_text().splitlines(),1):
 no,title,body,scope=l.split('|');k='F'+no;x=main(fs[k]);p=x['source']
 if no=='077':p=str(W/'beta-spectrum/README.md')
 if no=='393':p=str(W/'universal-record/README.md')
 tag='Study result'
 if no in ['035','149','398']or i in (10,17):tag='Independent calculation'
 if i==9:tag='New Lean proof of core'
 if no=='325':tag='Correction'
 key=f'J{i:02d}';custom.setdefault(k,[]).append(key)
 deltas.append(row(collection='Recovered results',id=key,title=title,statement=body,scope=scope,source=p,line=41 if i==10 else 1,evidence=tag,section='New results',tags=k,companion=Path.cwd()/('Audit.lean' if i==9 else 'census.py' if i==10 else 'independent.py') if tag.startswith(('New Lean','Independent')) else '',details=prior.get(k,'')))
folders=[];docs=[];hashmap=collections.defaultdict(set);fileset={}
for k,r in fs.items():
 for x in r:hashmap[x['sha256']].add(k)
 fileset[k]={x['sha256'] for x in r}
for k,r in fs.items():
 i=int(k[1:]);folder=dirs[i-1]['folder'];x=main(r);allhash=fileset[k];fresh={z['sha256']for z in r if z['first']==k}
 same=next((t for t in fs if t<k and allhash==fileset[t]),'')
 overlap=collections.Counter(t for h in allhash for t in hashmap[h]if t!=k)
 other=overlap.most_common(1)
 category,test=routes.get(i,('Composition and admission','Distinguish an available operation from an operation required by the comparison laws.'))
 decl=sum(int(z['decls'])for z in r);warn=sum(int(z['flags'])for z in r)
 passes=[Path(z['source']).name for z in r if z['cold']=='PASS']
 edits=sum(z['version']!='same' for z in r)
 label='Same content set as '+same if same else 'All content seen earlier' if not fresh else 'Source screen'
 if k in custom:label='See '+' / '.join(custom[k])
 if edits:label+=f' · {edits} file changes'
 note=f'{len(r)} files · {len(allhash)} distinct digests · {len(fresh)} first seen here · {decl} declaration lines · {len(logs[k])} logs.'
 if other:note+=f' Shares {other[0][1]} digests with {other[0][0]}.'
 if warn:note+=f' Inspect {warn} possible placeholder or axiom markers.'
 if passes:note+=' Earlier digest-matched PASS · '+', '.join(passes)
 if k in ('F308','F309'):test='Superseded inference. See F325 and J16 for the missing circuit implication.'
 if k in ('F133','F134'):test='Contains external source texts. Treat as supporting evidence only.'
 body=x['excerpt'] or ('Named declarations · '+x['names'] if x['names'] else 'The .obl source supplies a comparison view. No theorem extracted.')
 if k in ('F133','F134','F232'):body='Mixed evidence collection. See the file ledger for the source editions and accompanying formal declarations.'
 if k in custom:body=' '.join(j['statement']for j in deltas if j['id'] in custom[k])
 title=x['heading'].split(' • ')[0].strip('# ')[:110]
 if not title or any(z in title for z in ('http','/Users','\\','['))or k in ('F133','F134','F232'):title=folder
 folders.append(meta(row(collection=category,id=k,title=title,statement=body,evidence=label,scope=note,source=x['source'],line=x['line'],decision=test,section='Folders',tags=folder,review=x['sha256'])))
 for z in r:
  h=z['sha256']
  if z['first']!=k or z['source'].endswith('.obl') or h in {x['sha256']} or not (z['excerpt'] or z['names']):continue
  if k in ['F133','F134','F232','F006','F005','F400','F401','F396']or z['source'].endswith('.pdf'):continue
  if 'source_' in z['source'] or '/sources/'in z['source']:continue
  docs.append(row(collection='File leads',id='L'+str(len(docs)+1).zfill(5),title=Path(z['source']).name,statement=z['names'] or z['excerpt'],source=z['source'],line=z['line'],section='File leads',tags=k+' '+folder,evidence='Text screen',scope=z['limit'] if not z['names'] else str(z['decls'])+' declaration lines. Sampled names only.'))
save('Folders.csv',folders);save('Archive.csv',archive);save('Matrix.csv',matrix);save('Findings.csv',deltas);save('Selections.csv',deltas+sel)
data=deltas+archive+folders+programs+reg+docs
print('records',len(data),'unique',len(set((x['collection'],x['id'])for x in data)),len(docs),len(matrix))
save('register.csv',data)
print(collections.Counter(x['evidence']for x in archive),len(prior))
print([(x['id'],Path(x['source']).name)for x in deltas])
print('duplicate',sum(not any(x['first']==k for x in r) for k,r in fs.items()),sum(x['evidence'].startswith('Same')for x in folders))
manifest={x['source']:x for x in read(C/'sources.csv')}
for r in fs.values():
 for x in r:
  p=x['source'];manifest[p]=dict(source=p,unit='page' if p.endswith('.pdf')else 'line',extent='',sha256=x['sha256'],prior_sha256='',comparison=x['version'])
for p in links(data):
 if p not in manifest:manifest[p]=dict(source=p,unit='record' if p.endswith('/Matrix.csv') else 'line',extent='',sha256=digest(p),prior_sha256='',comparison='added')
for x in archive:
 if x['id'] in ['MS082','MS083','MS084','MS085','MS089','MS090','MS091','MS144']:
  manifest[x['source']].update(sha256=x['review'],comparison='corrected primary text')
save('sources.csv',list(manifest.values()))
print('sources',len(manifest))
