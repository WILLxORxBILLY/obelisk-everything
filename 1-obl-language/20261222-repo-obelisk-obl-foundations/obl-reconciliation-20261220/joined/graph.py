"""Read-only inputs, edition-local locators. Structural links preserve roles, direction and repetition."""
from pathlib import Path
import zlib,json,csv,sqlite3,re,hashlib,collections
D=Path(__file__).resolve().parent.parent
O=D.parent/'obl-settlement-20261220'
N=D.parent/'house-29203/network'
def digest(x):return hashlib.sha256(x).hexdigest()
def file(p):return digest((D/p).read_bytes())
def load(p):return json.loads((D/p).read_bytes())
def table(p):return list(csv.DictReader((D/p).open(),delimiter='\t'))
def ro(p):return sqlite3.connect(p.as_uri()+'?mode=ro&immutable=1',uri=True)
g=sqlite3.connect(':memory:')
ro(O/'graph.sqlite').backup(g)
g.execute('pragma foreign_keys=on')
def new(key,tag,args=(),**facts):
 g.execute('insert into object values(?,?,?)',(key,tag,json.dumps(facts,separators=(',',':'))))
 for i,(role,to,*prop) in enumerate(args):g.execute('insert into operand values(?,?,?,?,?)',(key,i,role,to,prop[0] if prop else 1))
 return key
def stats():return [g.execute('select count(*) from '+k).fetchone()[0] for k in ('object','operand')]
base=stats()
assert g.execute('select json_extract(facts,"$.sha") from object where id="kernel"').fetchone()[0]==file('proof/Kernel.lean')
b=new('edition.engine','native evaluator',sha=load('live/history.json')['engine'])
h=new('edition.reader','static translation',sha=file('proof/reader.py'))
rel=new('edition.release','release criterion',sha=file('proof/Release.lean'),log=file('proof/Release.log'))
for name,path in [('encoder','proof/encode.py'),('storage','proof/storage.py'),('compile','proof/encode_lib.py'),('handoff','proof/handoff.py'),('analysis','proof/privacy.py')]:
 new('edition.'+name,'source transformation',file=path,sha=file(path))
# Attach public addresses to the latest verified ranges. Ancestor prefixes are views.
old=load('../Pass62/lineage.json')['records'];mapping={x['id']:i for i,x in enumerate(old,1)}
for r in load('../ActiveObservatory/scope.json')['rows']:
 new('thread.'+r['id'],'thread',slot=mapping.get(r['id']),archived=r['archived'])
for v in table('joined/current.tsv'):
 assert v['check'] in ('inventory','range')
 new('seg.'+v['thread']+'.'+v['segment'],'prefix',[('thread','thread.'+v['thread'],0)],path=v['path'],lines=int(v['lines']),sha=v['sha'])
idx={}
for i,t in enumerate(old,1):
 src=json.loads((D.parent/'Pass62/sessions'/(t['id']+'.js')).read_text().strip()[5:-1])
 for n,role,seg,ln,stamp,body in src:idx[t['id'],str(seg),str(ln)]=digest(body.encode())
texts={(o['session'],o['segment'],o['line']):o['sha256'] for o in table('../Pass62/occurrences.tsv')}
seen=set();matches=0
for t,seg,ln,ordinal,entry,role,ts in csv.reader((D.parent/'ActiveObservatory/positions.tsv').open(),delimiter='\t'):
 k=(t,seg,ln);sha=texts.get(k)
 visible=sha==idx[k] if sha else None
 if sha:seen.add(k)
 if visible:matches+=1
 new('msg.'+'.'.join(k),'message locator',[('address','seg.'+t+'.'+seg)],line=int(ln),ordinal=ordinal,entry=int(entry),role=role,time=ts,prior_body_hash=sha,prior_text_present=visible)
assert seen==set(texts) and matches==18078
for i,r in enumerate(old,1):
 args=[('assignment','thread.'+r['id'],0)]
 if 'parent' in r:
  args.append(('inherited through exclusive ordinal',new(f'fork{i}','prefix inheritance',[('parent','thread.'+r['parent']),('branch','thread.'+r['id'])],stop=r['stop'],appearances=r['inherited'])))
 new('roster'+str(i),'study attribution',args,slot=i,oldPrefixes=[p[2] for p in r['segments']],masked=r['masked'])
def attested(q):return ('interpretation',q,0)
# Provider anchors. No private messages or session contents are copied.
providers={}
for label,p in [('Claude','claude/original-turns.tsv'),('Grok','grok/Anchors.tsv'),('Cursor','cursor/Primary-turns.tsv'),('October','joined/rulings.tsv')]:
 rows=table(p);providers[label]=rows
 for i,row in enumerate(rows,1):
  key=label+str(i)
  new(key,'authority locator',ledger=p,line=i+1,provider=label,row_sha=digest(json.dumps(row,sort_keys=True).encode()),session=row.get('session',row.get('session_or_conversation',row.get('id'))))
def by(label,f):
 return [label+str(i) for i,r in enumerate(providers[label],1) if f(r)]
def interpretation(k,inputs,status):
 return new('reading.'+k,'scoped reading',[('evidence',t) for t in inputs],status=status)
def claude(a):return by('Claude',lambda r:r['locator'] in a)
intro=by('Grok',lambda r:r['session'].startswith('41be5'))+by('Cursor',lambda r:r['session'].startswith('41be5'))
interpretation('language',intro,'same conversation, one author origin')
pair=interpretation('pair',claude(['4707','4711','4727','4731']),'v4 only')
interpretation('withdrawal',claude(['4390','4476','2450','1239','1312']),'do not promote')
interpretation('agent',by('October',lambda r:r['id'] in ['S47','S48','S52']),'historical model')
plan=['msg.'+old[0]['id']+'.0.'+str(i)for i in (16628,16936,17080)]
interaction=interpretation('plan',plan,'native computation required')
# Physical bindings and semantic interpretations intentionally cross by non-propagating analogy.
cards=load('proof/cards.json');prs=load('proof/privacy.json')['studies'];hs=load('proof/handoff.json');es=load('proof/encoders.json');ss=load('proof/storage.json')
assert len(cards)==len(prs)==len(hs)==len(es)==len(ss)==62
def register(key,mode,x,prior,source,lean,log,compiler):
 assert file(source)==x['sha256']
 p=new(key,'generated program',[('specification',prior),('emitter','edition.'+compiler)]+([('lowering','edition.compile')] if mode=='storage' else []),path=source,sha=x['sha256'],mode=mode)
 a=new(key+'.rust','run receipt',[('bytes',p),('interpreter',b)],digest=x['receipt'])
 claims=[]
 for j in range(x['judgments']):
  c=new(key+'.j'+str(j),'projected judgment',[('bytes',p),('translator',h),('rules','kernel')],declaration='S'+x['sha256']+'.j'+str(j),file=lean)
  claims.append(('judgment',c))
 return new(key+'.review','run and proof review',[('run',a)]+claims,log=log,checks=len(claims))
for i,(d,v,y,e,s) in enumerate(zip(cards,prs,hs,es,ss),1):
 k='bank'+str(i)
 path='../BlindSpots62/models/'+d['path'];assert file(path)==v['source']==d['digest']
 p=new(k,'model',[('motivated by','roster'+str(i),0)],sha=d['digest'],file=path,original=d['original'])
 names={}
 for a in d['defs']:
  names[a['name']]=new(k+'.'+a['name'],'local declaration',[('scope',p)]+[('ordered use',names[z]) for z in a['uses'] if z in names],line=a['line'])
 demands=[]
 for z in d['judgments']:
  q=new(k+'#'+str(z['idx']),'ordered finite claim',[('scope',p)]+[('ordered use',names[u]) for u in z['uses'] if u in names],line=z['line'],mode=z['mode'],op=z['op'],statement=z['source'])
  claim=new(q+'.map','host binding',[('parsed',q),('translator',h),('rules','kernel')],goal=z['goal'],witness=z['witness'])
  verdict=new(q+'.lean','finite goal check',[('binding',claim)],declaration=z['declaration'],line=z['leanLine'],file='proof/Studies.lean')
  if z['idx']<d['original']['checks'] and z['mode']=='refute' and z['op']=='covers':demands.append(('unmet answer',verdict))
 assert len(demands)==len(v['demands'])
 a=new(k+'.menu','release menu',demands+[('criterion',rel),('solver','edition.analysis')],demands=v['demands'],conflict=v['common'].get('conflict'),pooled_gap=v['pooled_gap'],channels=v['channels'])
 r=register(k+'.offer','handed labels',y,a,'proof/offers/'+y['program'],'proof/Handoffs.lean','proof/handoff.log','handoff')
 j=register(k+'.encode','encoder',e,a,'proof/encoders/'+e['file'],'proof/Encoders.lean','proof/encoders.log','encoder')
 z=register(k+'.store','storage',s,a,'proof/stores/'+s['file'],'proof/Storage.lean','proof/storage.log','storage')
 new(k+'.contract','storage review',[('direct table',r),('baseline code',j),('joint code',z)],group_inputs=s['inputs'],store_inputs=s['jointMinimum'],alphabet=s['count'],clique=s['clique'],smallerRejected=s['smallerRejected'])
# Owner-local causal lineage. Body sharing is separate from who authorized what.
heads={};bodies={}
for x in load('live/history.json')['events']:
 who=x['actor'];seq=x['seq'];sha=x['source'];refs=[]
 if sha not in bodies:
  assert file('live/owners/'+sha+'.obl')==sha
  bodies[sha]=new('body.'+sha,'owner source',sha=sha)
 if who in heads:
  before,oldsha=heads[who];assert oldsha==x['prior'];refs.append(('prior owner revision',before))
 if x['fromActor']:
  origin,z=heads[x['fromActor']];assert x['fromDigest']==z
  license=new('right'+str(seq),'granted transfer',[('issuing revision',origin),('receiving revision',before)],scope=x['right'])
  refs.extend([('grant',license),('sender',origin)])
 if x['observation']:refs.append(('read',new('fact'+str(seq),'input event',value=x['observation'])))
 step=new('event'+str(seq),'accepted revision',refs+[('result',bodies[sha]),('evaluator',b)],owner=who,support=x['occupied'],run=x['runDigest'])
 heads[who]=step,sha
new('continue','worked continuation',[('previous',heads['C'][0]),('engine',b)],source=file('live/Continue.obl'),receipt=load('live/history.json')['tail'])
restored=load('live/restore.json')
assert file('live/Restored.obl')==restored['snapshots'][0]['after']['source']
new('restore','process restore',[('prior revision','event9'),('engine',b)],script=file('live/restore.py'),result=file('live/restore.json'),after=restored['snapshots'][0]['after'])
new('pair-test','selection counterexample',[('engine',b),attested(pair),attested(interaction)],**load('live/pair.json'))
new('decision-test','policy comparison',[('engine',b),attested(interaction)],results=file('live/decision.json'),generator=file('live/decision.py'))

# Crosswalk and companion evidence, preserving every historical verdict.
fixes={
63:('Conditional mapping and finite tests','For complete row comparison D and direct B, K is derived. All four D,B pairs and 16 binary two-row tables checked.','Review the intended carrier. The separate involution theorem has additional hypotheses.'),
69:('Conditional theorem','Any zero-absorbing pairing with a positive edge implements OR via the two stated controlled placements. Four complete plane cases.','Bind the source edge and the placement mechanism for the chosen realization.'),
70:('Boolean identity','Boolean NAND for independent x,z and unit, both finite and general Boolean checks.','Operational phase preparation and recursive reuse require separate witnesses.'),
72:('Finite enumeration theorem','The compiled existential scan works on any supplied list. Two-witness tie and absence checked.','Supply complete enumeration for the source domain. Equality with any particular direct relation still needs its factorization.'),
117:('Conditional construction','Odd complete graph, even endpoint set. One explicit edge-disjoint trail per chosen pair. Parity and triangle identities checked.','A single open walk cannot have four odd endpoints. Bind admissible traversal and the physical meaning of silence.'),
151:('Model-specific count','Independent fixed setting likelihoods, 216 words, 56 products, polynomial span 20, three free coordinates.','Confirm independent repetitions, model and length. No ceiling over all lengths.'),
152:('Model-specific count','Given the six orbit menus, 128 equivariant choices, 56 productive. Twelve fixed by argument reversal.','Orbit reduction and cyclic cancellation have separate premises.'),
153:('Equivariance refuted','No bijection intertwines word reversal with reversal of operation inputs.','Other proposed correspondences must specify their own actions and observable implications.')}
proofs=load('proof/repair.json')
support=collections.defaultdict(list)
for f in proofs['checks']:
 p='proof/repairs/'+f['path'];assert file(p)==f['sha256']
 support[int(str(f['row']).rstrip('b'))].append(('finite evidence',new('fix'+str(f['row']),'repair tests',[('evaluator',b),('rules','kernel'),('translation',h)],**dict(f,path=p))))
generic=new('fix.rules','parametric repairs',sha=file('proof/Repairs.lean'),log=file('proof/Repairs.log'))
count=new('fix.count','combinatorial calculation',script=file('proof/repair.py'),**proofs['derived'])
catalog=load(N/'meaning/registry.json')
assert file(N/'meaning/registry.json')==g.execute('select json_extract(facts,"$.sha") from object where id="registry"').fetchone()[0]
db=ro(N/'capture.db')
for i,x in enumerate(catalog['cases']):
 row=db.execute('select text from version where uid=? and digest=?',(x['uid'],x['digest'])).fetchone()
 assert zlib.decompress(row[0]).decode()[x['start']:x['end']]==x['claim']
rs=table(O/'authority/residuals.tsv')
with open(D/'Residuals.tsv','w') as o:
 w=csv.writer(o,delimiter='\t');w.writerow([*rs[0],'new_scope','current_evidence','remaining','node'])
 for r in rs:
  i=int(r['registry_id']);x=catalog['cases'][i]
  assert x['uid']==r['exact_uid'] and x['digest']==r['source_version_digest'] and x['claim'].split()==r['original_claim'].split(),i
  a,b1,c=fixes.get(i,('Inherited · '+r['disposition'],r['decided_now'],r['remaining_map_or_obligation']))
  args=[('prior interpretation','review'+str(i))]+support[i]
  if i in fixes:args.append(('supplement',generic if i<=117 else count))
  node=new('work'+str(i),'translation obligation',args,status=a,new_evidence=b1,remaining=c)
  w.writerow([*r.values(),a,b1,c,node])
# These links document the grounds of recommendations. They do not promote an interpretation.
spec=Path.home()/'ArkenOS/qntm-oblsk/obelisk/spec'
for row in table(spec/'ORDER.tsv'):
 tag=row['item'];q=spec/tag/'text.md'
 new(tag,'register item',path=str(q),sha=file(q),layer=row['layer'],heading=q.read_text().splitlines()[0])
eventsFile=spec.parent.parent/'.arkenos/exports/elemental-foundations-transcript/transcript.txt'
source=eventsFile.read_bytes().splitlines()
for no in [239,249,1167,1455]:
 end=next(j for j in range(no,len(source)) if source[j].startswith(b'===== '))
 new('foundation'+str(no),'register source',path=str(eventsFile),line=no,end=end,role=source[no-1].decode().split(' |')[0][6:],sha=digest(b'\n'.join(source[no-1:end])))
new('withdrawn','withdrawal',[('author record','foundation1455')],scope=['F23','F24'])
index={
1:'reading.agent reading.pair reading.withdrawal reading.plan event4 event7 event8',
2:'F20 F21 F22 withdrawn bank40.contract bank61.contract',
3:'D6 D7 foundation239 foundation249 F18 F19 reading.pair right6',
4:'D6 D7 foundation239 foundation249 pair-test decision-test',
5:'F20 F21 F22 event4 event7 event8',
6:'F3 F12 right6 bank59.contract',
7:'D1 D2 D3 D7 reading.language reading.plan edition.engine',
8:'F8 bank57.contract bank58.contract t63P',
9:'D3 D4 D5 F9 F10 F17 fix69',
10:'F11 F12 F13 F14 F15 bank7',
11:'F12 F14 decision-test restore',
12:'D4 F13 F15 F16 F17 kernel host edition.reader',
13:'edition.engine kernel edition.reader reading.language',
14:'registry event9 continue restore Cursor25 Cursor26 Cursor27',
15:'reading.withdrawal reading.agent withdrawn',
16:'D6 D7 F19 F20 F21 F22 foundation1167 pair-test',
17:'F5 F6 F7 F8 F18 F19 bank14.contract',
18:'D5 F9 F10 F11 F17 fix69 fix70',
19:'protocol t63P t63K',
20:'F22 edition.release bank59.contract restore continue'}
for i,scope in [(1,'Gemini'),(11,'SourceAudit'),(13,'Swift'),(17,'Phase'),(18,'Uniform'),(2,'Guard'),(19,'Inquiry')]:
 path={'Gemini':'/Users/will/.codex/attachments/0049127d-9128-4779-897d-d68dfc5b0ad0/Pasted text.txt','SourceAudit':'../obl-blueprint-20261220/implementation/Source-Audit.md','Swift':'/Users/will/Developer/obelisk-core-frozen/README.md','Phase':'../obl-settlement-20261220/foundations/phase/README.md','Uniform':'../obl-settlement-20261220/machine/Uniform.lean','Guard':'../obl-settlement-20261220/contacts/Theorem.md','Inquiry':'../obl-settlement-20261220/inquiry/receiver-notes.md'}[scope]
 new('basis.'+scope,'design source',path=path,sha=file(path));index[i]+=' basis.'+scope
for keyword,lane,rule in [('span','Grok',15),('nappe','Grok',17),('matched','Cursor',19),('produced','Cursor',14)]:
 terms=by(lane,lambda r:keyword.lower() in str(r).lower())
 if terms:index[rule]+=' '+' '.join(terms)
with open(D/'grounds.tsv','w') as dst:
 w=csv.writer(dst,delimiter='\t');w.writerow(['decision','topic','dependency_ids','status'])
 for line in (D/'Decisions.md').read_text().splitlines():
  if not re.match(r'^\| [0-9]{2} \|',line):continue
  no,label,txt=map(str.strip,line.split('|')[1:4]);deps=index[int(no)].split()
  key=new('decision'+no,'design recommendation',[('review basis',q) for q in deps],topic=label,text=txt,ratified=False)
  w.writerow([no,label,' '.join(deps),'proposed for review'])
 assert g.execute("select count(*) from object where kind='design recommendation'").fetchone()==(20,)


def impacts(k):
 return dict(g.execute('''with recursive affected(id) as (values(?) union select application from affected join operand on id=target where propagates=1) select id,kind from affected join object using(id)''',(k,)))
tests=['bank59','bank59#0','right6','event4','event8','reading.pair','kernel','s0','review117','Claude1','edition.release']
p={k:impacts(k) for k in tests}
assert 'bank59.contract' in p['bank59'] and 'bank58.contract' not in p['bank59']
assert 'continue' in p['right6'] and 'event8' not in p['right6'] and 'event8' not in p['event4']
assert 'continue' not in p['event8'] and 'pair-test' not in p['reading.pair']
assert sum(v=='storage review' for v in p['edition.release'].values())==62
assert not g.execute('pragma foreign_key_check').fetchall()
assert g.execute('pragma integrity_check').fetchone()==('ok',)
out=dict(base=base,total=stats(),kinds=dict(g.execute('select kind,count(*) from object group by kind')),checks={k:dict(collections.Counter(v.values()))for k,v in p.items()},sources=len(catalog['cases']),positions=len(seen),historicalBodiesMatched=matches,roleEvidence={k:[r[0] for r in g.execute('select target from operand where application=?',(k,))]for k, in g.execute("select id from object where kind='scoped reading'")})
deck=[]
for k,j in g.execute("select id,facts from object where kind='design recommendation' order by id"):
 deps=[]
 for dep,ty,facts in g.execute("select o.id,o.kind,o.facts from operand a join object o on a.target=o.id where a.application=? order by a.pos",(k,)):
  facts=json.loads(facts)
  deps.append(dict(node=dep,kind=ty,name=facts.get('heading')or facts.get('status')or facts.get('topic')or'',file=facts.get('path')or facts.get('ledger')or'',line=facts.get('line'),references=[t[0] for t in g.execute("select target from operand where application=? order by pos",(dep,))]))
 deck.append(dict(node=k,**json.loads(j),grounds=deps))
(D/'grounds.json').write_text(json.dumps(deck,indent=1)+'\n')
g.commit()
with sqlite3.connect(D/'graph.sqlite') as o:g.backup(o)
(D/'graph.json').write_text(json.dumps(out,indent=1)+'\n')
print(out['base'],out['total'],out['roleEvidence'])

