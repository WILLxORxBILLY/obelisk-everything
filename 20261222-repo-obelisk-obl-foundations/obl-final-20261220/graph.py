"""Edition-local graph. The original graph stays read-only."""
from sources import *
from collections import Counter
base=sqlite3.connect('file:'+str(R/'graph.sqlite')+'?mode=ro&immutable=1',uri=True)
dst=D/'ledger.sqlite'
con=sqlite3.connect(dst)
base.backup(con);base.close()
con.execute('pragma foreign_keys=on')
def put(i,k,f,links=()):
 con.execute('insert into object values (?,?,?)',(i,k,json.dumps(f,separators=(',',':'),ensure_ascii=False)))
 for j,(r,t,b) in enumerate(links):con.execute('insert into operand values(?,?,?,?,?)',(i,j,r,t,b))
def file(p):return dict(path=os.path.relpath(p,D),sha=sha(p.read_bytes()))
def totals():return [con.execute('select count(*) from '+t).fetchone()[0]for t in ['object','operand']]
old=totals()
def node(t):return 'edition.'+t
ranges=get(G/'close.json')
for x in ranges['rows']:
 n=str(x['i']);links=[('continuation','thread.'+x['id'],0)]
 for j,(p,u,h) in enumerate(x['segments']):
  oid='cut.'+n+'.'+str(j)
  put(oid,'edition prefix',dict(p=p,lines=u,sha=h))
  links.append(('source prefix',oid,1))
 put('history.'+n,'edition range',{k:x[k] for k in ['id','hash','local','inherited','masked']},links)
for n,h,topics in get('note-index.json'):
 nh=file(G/'notes'/(n+'.md'))['sha']
 put('note.'+n,'secondary reading',dict(hash=h,liveHash=nh,tags=topics),[('range','history.'+n,1)] if n.isdigit()else [])
for x in get('thread.json'):
 if x['role']=='UserMessage' or x['phase']=='final_answer':
  put('turn.'+str(x['line']),'current thread locator',x,[('same thread','thread.'+ranges['rows'][2]['id'],0)])
for k,fn,refs in [('a1','Rigidity',['F18','F8']),('a2','First',['D7']),('conserve','Conservation',['F22']),('tree','trees',[]),('loss','loss',[]),('basis','Kernel',[]),('translator','reader',[]),('local','Local',[])]:
 f=D/(fn+('.lean'if fn in ['First','Rigidity','Kernel','Local','Conservation']else '.py'))
 put(node(k),'artifact',file(f),[('related formulation',key,0)for key in refs])
for j,(a,b,c) in enumerate(zip(get('public.json'),get('exposure.json'),get('selection.json'))):
 put('trial.'+str(j),'inquiry domain',a)
 put('price.'+str(j),'optimal transcript counts',b,[('menu','trial.'+str(j),1),('split theorem',node('a2'),1)])
 put('orders.'+str(j),'optimal strict words',c,[('menu','trial.'+str(j),1)])
for a,b in zip(get('custody.json'),get('frontier.json')):
 j=str(a['i'])
 put('resume.'+j,'private state frontier',dict(witness=a,minimum=b['minimum']),[('observation model','price.'+j,1),('inversion',node('conserve'),1)])
for x in get('loss.json'):
 i=str(x['i']);put('erasure.'+i,'one-column contract',{k:v for k,v in x.items()if k!='audit'},[('reader demands','bank'+i+'.contract',1),('solver',node('loss'),1)])
def checked(t,p):
 log=(D/(t+'.log')).read_text();assert 'error:' not in log and 'sorryAx' not in log
 body=(D/(t+'.lean')).read_text()
 put('proof.'+t,'proof context',dict(source=file(D/(t+'.lean')),log=file(D/(t+'.log'))),[('kernel functions',node('basis'),1),('translator',node('translator'),1)]+([('special cases',node('local'),1)]if t=='ReturnCheck'else []))
 for a in get(t+'.json'):
  if t=='Additional':
   b={Path(x['path']).name:Path(x['path'])for x in get(G/'bond.json')}
   b.update({'Encounter.obl':G/'Encounter.obl','SeamProjection.txt':D/'SeamProjection.txt'});f=b[a['path']]
  else:f=p/a['path']
  source=file(f);assert source['sha']==a['digest']
  i=f.stem;id=t+'.'+i
  links=[]
  if t=='Additional' and i=='SeamProjection':
   put('signed.input','signed source',file(b['Seam.obl']))
   put('signed.bridge','basis evaluation',file(D/'extra.py'),[('input','signed.input',1)])
   links=[('calculation','signed.bridge',1)]
  if t=='CasesCheck':links=[('inspired by','note.'+i,0)]
  if t in ['ReturnCheck','GroupsCheck','CompiledCheck']:links=[('corresponding bank','bank'+i,0)]
  if t=='Policies':links=[('tree','price.'+str(int(i[6:])),1)]
  if t=='Selector':links=[('input','trial.'+str(j),1)for j in range(96)]
  if i=='Acquire85':links=[('menu','trial.85',1),('storage','resume.85',1)]
  if i=='Resume85':links=[('private record','Handoff.Acquire85.review',1),('visible order','orders.85',1)]
  if i in ('Futures','Return85'):links=[('order','orders.85',1)]
  if i=='Erasure':links=[('erasure','erasure.7',1)]
  put(id,'edition source',dict(**source,receipt=a['receipt'],start=a['firstLine']),links)
  lines=f.read_text().splitlines()
  for j,c in enumerate(a['claims']):
   assert c['source']==lines[c['line']-1].split('#')[0].strip()
   assert "'"+c['declaration']+"'" in log
   oid=id+'#'+str(j)
   put(oid,'projection',dict(line=c['line'],command=c['source'],projection=c['projection']),[('occurrence',id,1),('translation',node('translator'),1)])
   put(oid+'.lean','bound declaration',dict(decl=c['declaration']),[('proposition',oid,1),('proof context','proof.'+t,1)])
  put(id+'.review','finite scope evidence',dict(count=len(a['claims'])),[('declaration',id+'#'+str(j)+'.lean',1)for j in range(len(a['claims']))])
for z in get('timeline.json'):
 n=str(z['slot']);p=G/z['path'];assert file(p)['sha']==z['sha']
 refs=[('observations','history.'+n,1)]if n.isdigit() else [('related notes','note.'+n,0)]
 put('trajectory.'+n,'timeline partition',z,refs)
for t,p in [('Additional',D),('Handoff',D),('Postcondition',D),('CasesCheck',G/'cases'),('GroupsCheck',G/'groups'),('CompiledCheck',G/'compiled'),('ReturnCheck',G/'return'),('Policies',D/'policies'),('Selector',D),('FuturesCheck',D)]:checked(t,p)
for i in range(1,63):
 s=str(i)
 put('continuity.'+s,'handoff review',{},[('calculation','erasure.'+s,1)]+[('evidence',f+'.'+s+'.review',1)for f in ['ReturnCheck','GroupsCheck','CompiledCheck']])
for j,ids in enumerate([[3,4,5,6,16],[2,9,10],[1,14,20],[7,11,13,18],[12,15],[8,17,19]],1):
 refs={1:['edition.a1','edition.a2','Selector.Choice.review','FuturesCheck.Futures.review','Postcondition.Return85.review'],2:['FuturesCheck.Erasure.review','Handoff.Resume85.review']+['resume.'+str(k)for k in range(96)]+['continuity.'+str(k) for k in range(1,63)]+['price.'+str(k)for k in range(96)],3:['restore'],4:['proof.Policies'],5:['proof.CasesCheck'],6:['edition.tree','proof.Additional']}[j]
 put('gate.'+str(j),'candidate ruling',dict(adopted=False),[('previous recommendation',f'decision{k:02}',1)for k in ids]+[('basis',k,1)for k in refs])
con.execute('create index if not exists editionImpact on operand(target,propagates)')
assert not list(con.execute('pragma foreign_key_check')) and con.execute('pragma integrity_check').fetchone()[0]=='ok'
def impact(i):
 return [x[0]for x in con.execute('with recursive u(i) as (select ? union select application from operand join u on target=i where propagates=1) select i from u order by i',(i,))]
q=impact('trial.85');assert 'gate.1'in q and 'gate.2'in q and 'gate.3'not in q and 'FuturesCheck.Futures#0.lean'in q
assert 'gate.2'in impact('bank7.contract')
assert 'CasesCheck.85.review' not in impact('note.85')
save('ledger.json',dict(base=old,total=totals(),impact85=q,kinds=dict(con.execute('select kind,count(*)from object group by kind'))))
print(old,totals(),len(q));con.commit();con.close()
