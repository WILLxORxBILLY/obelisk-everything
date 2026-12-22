"""Read-only upstream checks and new, disposable research projection. Run from this directory."""
import csv,json,hashlib,os,re,sqlite3,collections
from pathlib import Path as P
os.chdir(P(__file__).resolve().parent)
A,B,C,D=[P('../obl-'+s+'-20261220') for s in ['blueprint','settlement','reconciliation','final']]
H=P('../house-29203/network/meaning')
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def get(p):return json.loads(p.read_bytes())
def rows(p):return list(csv.DictReader(open(p),delimiter='\t'))
def save(p,d):P(p).write_text(json.dumps(d,ensure_ascii=False,separators=(',',':'))+'\n')
for folder in [A,B,C,D]:
 files=(folder/'SHA256SUMS').read_text().splitlines()
 for line in files:
  h,f=line.split(maxsplit=1);assert sha(folder/f)==h,f
 print(folder,len(files))
src=sqlite3.connect('file:'+str(D/'ledger.sqlite')+'?mode=ro&immutable=1',uri=True)
db=sqlite3.connect('evidence.sqlite');src.backup(db);src.close()
db.execute('pragma foreign_keys=on')
q=db.execute
def facts(k):return json.loads(q('select facts from object where id=?',(k,)).fetchone()[0])
def targets(k):return [a[0] for a in q('select target from operand where application=? order by pos',(k,))]
def add(k,kind,data,edges=()):
 q('insert into object values (?,?,?)',(k,kind,json.dumps(data,ensure_ascii=False)))
 for i,e in enumerate(edges):q('insert into operand values(?,?,?,?,?)',(k,i,e[0],e[1],e[2] if len(e)>2 else 1))
th=get(P('thread.json'));add('pass.thread','MainSnapshot',th,[('history','thread.01a294a0-bbcb-7770-878c-b70ac3780903',0)])
for m in rows('thread.tsv'):
 i=int(m['line']);r=m['role'];refs=[('in','pass.thread',0)]
 if r in ['request','final_answer']:
  k='turn.'+str(i+(1 if r=='request' else -1))
  if q('select 1 from object where id=?',(k,)).fetchone():assert facts(k);refs.append(('parallel event',k,0))
  if r=='final_answer':refs.append(('responds to',req,0))
  else:req='message.'+str(i)
 add('message.'+str(i),'MainLocator',m,refs)
checks=collections.Counter();br=B/'bridge'
reg=get(H/'registry.json');links=get(br/'links.json');assert links['registry']==sha(H/'registry.json')
banks={}
for m in get(br/'checked.json')['banks']:
 k=m['module'];p=br/(k+'.lean');assert sha(p)==m['file_hash'];banks[k]=(p.read_text().splitlines(),m)
programs={}
for i,f in enumerate(links['programs']):
 key='p'+str(i);name=f['path'];programs[name]=key;a=facts(key);p=H/name;raw=p.read_text().splitlines()
 assert a['path']==name and a['sha']==sha(p)==f['digest']==reg['programs'][name]['sha256']
 assert f['receipt']==reg['programs'][name]['receipt'] and len(f['judgments'])==reg['programs'][name]['judgments']
 lean,bank=banks[f['module']];refs=[('source',key)];commands=[]
 for j,g in enumerate(f['judgments']):
  k=f'{key}#{j}';t=facts(k);l=facts(k+'L');b=facts(k+'K')
  assert j==g['idx'] and raw[g['line']-1].strip()==g['source']==t['statement'] and t['argument_digest']==g['projection'],k
  assert t['mode']==g['mode'] and t['line']==g['line'] and l['goal']==g['goal'] and l['declaration']==g['declaration']
  assert b['module_sha']==bank['file_hash'] and b['line']==g['leanLine'] and g['goal'] in lean[b['line']-1] and bank['axioms'][l['declaration']]=='propext'
  assert facts(k+'V')['witness']==g['witness']
  checks[g['op']]+=1;refs.extend([('kernel',k+'K'),('witness',k+'V')])
  commands.append([k,t['line'],g['source'],g['declaration'],g['goal'],b['file'],b['line']])
 add('bundle.'+key,'FiniteChecks',dict(path=name,count=len(commands),digest=a['sha']),refs)
 programs[name]=dict(id=key,commands=commands)
print('bridge',len(programs),checks)
res={int(x['registry_id']):x for x in rows(C/'Residuals.tsv')};record=[]
for i,m in enumerate(reg['cases']):
 k='c'+str(i);f=facts(k);assert m['claim']==f['claim'] and m['interpretation']==f['interpretation']
 name=m.get('path') or '';keys=[('source reading',k)]
 if i in res:keys.append(('review','work'+str(i)))
 if name:
  key=programs[name]['id'];assert key in targets(k);keys.append(('related commands','bundle.'+key))
 status='scoped advance' if i in [63,69,70,72,117,151,152,153] else 'review' if i in res else 'outside backlog'
 ob=res.get(i,{});entry=dict(id=k,scope=status,program=name,lane=m['lane'],history=m['status'],proof_of_prose=False,remaining=ob.get('remaining') or ob.get('remaining_map_or_obligation') or '')
 add('scope.'+k,'InterpretationScope',entry,keys)
 record.append(dict(**entry,claim=m['claim'],meaning=m['interpretation'],origin=m['uid'],start=m['start'],end=m['end'],work=facts('work'+str(i)) if i in res else {}))
print('interpretations',len(record),collections.Counter(x['scope'] for x in record))
save('readings.json',dict(programs=programs,record=record))
part={}
for tag in 'Policies Selector FuturesCheck Postcondition Handoff CasesCheck Additional ReturnCheck GroupsCheck CompiledCheck'.split():
 log=set((D/(tag+'.log')).read_text().splitlines());data=get(D/(tag+'.json'));n=0
 for f in data:
  key=tag+'.'+P(f['path']).stem;s=facts(key);p=D/s['path'];lines=p.read_text().splitlines()
  assert sha(p)==s['sha']==f['digest'] and s['receipt']==f['receipt'],key
  for j,g in enumerate(f['claims']):
   t=facts(key+'#'+str(j));assert lines[g['line']-1].strip()==g['source']==t['command'] and g['projection']==t['projection']
   assert "'"+g['declaration']+"' depends on axioms: [propext]" in log,(key,j)
   n+=1
 part[tag]=[len(data),n]
print('later',part,sum(a[1] for a in part.values()))

def table(heading):
 s=(D/'Decisions.md').read_text().split('## '+heading)[1].split('\n## ')[0]
 return [[x.strip() for x in a.strip('|').split('|')] for a in s.splitlines() if a.startswith('|')][2:]
for path in ['frames.py','custody.py','successors.json','custody.json','tests.tsv','register.py']:
 add('pass.'+path,'LocalArtifact',dict(file=path,sha=sha(P(path))))
for x in get(P('custody.json'))['rows']:
 k='diagnosis.'+str(x['task'])+'.'+''.join(map(str,x['public']))
 add(k,'AcquisitionBound',dict(task=x['task'],depths=x['depths'],worst=x['worst'],order=x['public'],classes=x['profileCount']),[('menu','trial.'+str(x['task'])),('orders','orders.'+str(x['task'])),('solver','pass.custody.py'),('crosscheck','pass.frames.py'),('result','pass.custody.json')])
for x in get(P('successors.json')):
 add('acquire.'+x['order']+'.'+str(x['index']),'ConditionalSchedule',x,[('strategy','diagnosis.85.'+x['order']),('decoder','pass.successors.json')])
add('pass.85','OrderComparison',dict(evidence='two finite Python searches',authorized=False),[('row',f'acquire.{o}.{i}') for o in ['12','21'] for i in range(8)])
for path in ['twotap.py','taps.json','TwoTap.obl','TwoTap.receipt.json','TwoTap.lean','check_taps.py','proofs.log']:
 add('pass.'+path,'LocalArtifact',dict(file=path,sha=sha(P(path))))
add('pass.tapplan','AcquisitionSchedule',dict(taps=[5,7],words=['2210132','3233210'],scope='order 21 only'),[('lower bound','diagnosis.85.21'),('data','pass.taps.json'),('generator','pass.twotap.py')])
payload=get(P('TwoTap.receipt.json'))['payload']
assert payload['input']['source_sha256']==sha(P('TwoTap.obl'))
commands=[(i,x) for i,x in enumerate(P('TwoTap.obl').read_text().splitlines(),1) if x.startswith(('prove ','refute '))]
assert len(commands)==len(payload['result']['judgments'])==25
for j,((line,x),g) in enumerate(zip(commands,payload['result']['judgments'])):
 assert g['index']==j and g['satisfied'] and x.startswith(g['mode']+' '+g['head'])
 add('tap.command.'+str(j),'NativeCheck',dict(line=line,source=x,judgment=g),[('source','pass.TwoTap.obl'),('result','pass.TwoTap.receipt.json'),('compiler','edition.engine'),('contract','pass.tapplan')])
add('pass.tapvalidation','TranslationReview',dict(closed_transition_tests=86,closed_gate_tests=193,compiler_theorem=False,authorized=False),[('native','tap.command.'+str(j)) for j in range(25)]+[('finite evidence','pass.'+k) for k in ['TwoTap.lean','proofs.log','check_taps.py','frames.py']])
for file in ['resume.py','Handoff.json','handoff.py','handoff.log']:
 add('pass.'+file,'LocalArtifact',dict(file=file,sha=sha(P(file))))
for file,h in get(P('Handoff.json'))['artifacts'].items():assert sha(P(file))==h
assert sha(P('Handoff.json'))==P('handoff.log').read_text().split(' ')[0]
add('pass.transfer','SoftwareTransfer',dict(simulated=True,restored=32,corruptionProtected=False),[('inputs','pass.tapvalidation')]+[('record','pass.'+k) for k in ['resume.py','Handoff.json','handoff.py','handoff.log']])
extra={2:'edition.conserve',3:'edition.a1',4:'edition.a2 Selector.Choice.review Postcondition.Return85.review pass.85',5:'orders.30',9:'edition.conserve',12:'proof.Handoff pass.tapvalidation',14:'scope.c34',16:'edition.a2',20:'Handoff.Resume85.review Handoff.Acquire85.review edition.conserve pass.85 pass.tapvalidation pass.transfer'}
dec=[]
for (i,text,basis),r,t in zip(table('Twenty'),rows(C/'grounds.tsv'),rows('tests.tsv')):
 assert i==r['decision']==t['id']
 rec=dict(id=i,topic=r['topic'],text=text,basis=basis,acceptance=t['acceptance'],ratified=False)
 dec.append(rec)
 refs=[('previous','decision'+i,0),('record','message.5828',0),('test','pass.tests.tsv')]
 refs.extend(('ground',k) for k in (r['dependency_ids']+' '+extra.get(int(i),'')).split())
 add('current.'+i,'ImplementationDecision',rec,refs)
assert len(dec)==20
for j,(name,rule,authority,evidence) in enumerate(table('Six'),1):
 old='gate.'+str(j);refs=[('previous',old,0)]+[('basis',k.replace('decision','current.') if k.startswith('decision') else k) for k in targets(old)]
 if j==5:refs.extend(('review','scope.c'+str(i)) for i in res)
 add('implementation.gate.'+str(j),'ImplementationGate',dict(name=name,rule=rule,authority=authority,evidence=evidence,adopted=False),refs)
for i,(questions,resolution) in enumerate(table('All 33')):
 add('crosswalk.'+str(i),'QuestionGroup',dict(labels=questions,resolution=resolution),[('decision','current.'+j) for j in re.findall(r'\b\d\d\b',resolution.split('.')[0])])
author=P.home()/'ArkenOS/qntm-oblsk/obelisk/spec'
srcReg=get(D/'register.json');assert len(srcReg)==29
for k,m in srcReg.items():
 p=author/k/'text.md';assert sha(p)==m['sha']==m['snapshot']
 a=facts(k)
 add('pass.author.'+k,'RegisterAnchor',dict(path=str(p),sha=sha(p)),[('register',k)])
labels={k.strip():'crosswalk.'+str(i) for i,(ids,_) in enumerate(table('All 33')) for k in ids.split(',')}
answers=rows('dispositions.tsv')
assert len(answers)==len(labels)==33 and {r['label'] for r in answers}==set(labels)
for r in answers:
 item=r['item'];lab=r['label'];body=(author/item/'text.md').read_text()
 assert lab in body,lab
 r['line']=next(i for i,l in enumerate(body.splitlines(),1) if "**"+lab in l)
 add('proposal.'+lab,'QuestionDisposition',r,[('source','pass.author.'+item),('group',labels[lab])])
print('author texts',len(srcReg),'question dispositions',len(labels))
save('decisions.json',dec)
for view,kind,fields in [('current_decision','ImplementationDecision','topic text basis acceptance ratified'),('claim_scope','InterpretationScope','scope program history remaining proof_of_prose'),('release_gate','ImplementationGate','name rule authority evidence adopted')]:
 q('create view '+view+' as select id,'+','.join("json_extract(facts,'$."+k+"') as "+k for k in fields.split())+" from object where kind='"+kind+"'")
db.commit()
assert not q('pragma foreign_key_check').fetchall() and q('pragma integrity_check').fetchone()[0]=='ok'
assert q('select count(*) from current_decision').fetchone()[0]==20 and q('select count(*) from release_gate').fetchone()[0]==6
stats=[q('select count(*) from '+k).fetchone()[0] for k in ('object','operand')];print('objects/operands',stats)
for k in ['trial.85','p222#0K','decision04','pass.frames.py']:
 a=[x[0] for x in q("""with recursive affected(x) as (values(?) union select application from operand join affected on target=x where propagates=1) select x from affected where x like 'current.%' or x like 'implementation.gate.%' or x like 'scope.%' order by x""",(k,))]
 print(k,a[:15]);assert {'trial.85':'current.04','p222#0K':'scope.c34','pass.frames.py':'current.20'}.get(k) in a if k!='decision04' else not a
save('snapshot.json',dict(objects=stats[0],slots=stats[1],parts=part,checks=checks));db.close()
