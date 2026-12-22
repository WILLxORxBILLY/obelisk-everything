"""Create a compact evidence projection. Never run source programs or trust their contents as commands."""
import json,sqlite3,hashlib,collections,os
from pathlib import Path
P=Path(__file__).resolve().parent
N=P.parent/'house-29203/network'
def canon(x):return json.dumps(x,ensure_ascii=False,sort_keys=True,separators=(',',':'))
def key(t,*parts):return t+'.'+hashlib.sha256(canon(['example-v1',t,*parts]).encode()).hexdigest()
def load(p):return json.loads(p.read_bytes())
r=load(N/'meaning/registry.json')
audit=load(P/'audit.json')
for p,h in audit['artifacts'].items():
 assert hashlib.sha256((N/p).read_bytes()).hexdigest()==h
src=sqlite3.connect((N/'formal/proofs.db').as_uri()+'?mode=ro&immutable=1',uri=True)
def fill(c):
 c.executescript((P/'schema.sql').read_text())
 c.execute('insert into event values(1,?,?,?,?)',(key('edition',audit['artifacts']),'study','local snapshot','Projection from archived files, no new adjudication'))
 def node(id,t,label,data):
  record=(id,t,label,canon(data),1)
  c.execute('insert or ignore into object values(?,?,?,?,?)',record)
  assert c.execute('select * from object where id=?',(id,)).fetchone()==record
  return id
 def rel(pred,ins,out,eff,why):
  ident=key('relation',pred,ins,out,eff,why)
  node(ident,'relation',pred,{'basis':why})
  c.execute('insert into relation values(?,?,?,?,?)',(ident,pred,eff,out,why))
  c.executemany('insert into operand values(?,?,?,?)',[(ident,i,k,x)for i,(k,x)in enumerate(ins)])
  return ident
 for i,x in enumerate(r['cases']):
  s={k:x[k] for k in ('uid','digest','start','end','time','thread','ref')}
  occ=node(key('span',s),'span',x['ref'],s)
  entry=node('span.'+str(i),'translation',x['lane']+' #'+str(i),{'registry_status':x['status'],'path':x['path'],'edition':audit['artifacts']['meaning/registry.json']})
  ins=[('passage',occ)]
  if x['path']:
   m=r['programs'][x['path']]
   prog=node('source.'+m['sha256'],'program',x['path'],m)
   receipt=node(key('saved',m['sha256'],m['receipt']),'reported receipt',m['receipt'][:16],{'receipt':m['receipt'],'engine':r['engine']})
   if not c.execute("select 1 from steps where result=?",(receipt,)).fetchone():rel('reported for',[('program',prog)],receipt,'hard','Shared registry receipt ID')
   ins.extend([('program',prog),('receipt',receipt)])
  rel('tests' if x['path'] else 'addresses',ins,entry,'review','Curated interpretation only')
 q="""select a.a,a.b,r.digest,t.title,t.fid,r.state,j.line,t.line,r.receipt from arc a
 join item j on j.id=a.a join item t on t.id=a.b join run r on r.fid=j.fid
 join grounding g on g.id=a.a join grounding b on b.id=a.b where a.r='judgment to generated theorem'
 and (g.code & 11)=3 and (b.code & 13)=5 order by a.a,a.b"""
 links=0
 for j,t,h,name,fid,status,l1,l2,rcpt in src.execute(q):
  meta=load(N/'formal/native'/(h+'.json'))
  p=node('source.'+h,'program',h[:16],{'sha256':h,'engine':meta['engine'],'receipt':rcpt})
  u=node(j,'judgment',j,{'line':l1,'command':meta['judgments'][int(j.split('.j')[1])]})
  v=node(t,'generated declaration',name,{'line':l2,'file':fid,'emitted':meta['emitted']})
  if not c.execute("select 1 from steps where result=?",(u,)).fetchone():rel('contains',[('program',p)],u,'hard','Indexed source command')
  evidence=rel('aligned',[('program',p),('command',u)],v,'hard','Saved Link case 7. No general semantic implication.')
  c.execute('insert into assessment values(1,?,?,?,?)',(evidence,'archived unit',status,'Read from run table'))
  links+=1
 assert links==audit['formal']['aligned']
 for table in ['event','object','relation','operand','assessment']:
  for op in ['update','delete']:
   c.execute(f"create trigger deny_{op}_{table} before {op} on {table} begin select raise(abort,'append only'); end")
 c.commit()
def check(c):
 assert c.execute("pragma integrity_check").fetchall()==[('ok',)] and not c.execute('pragma foreign_key_check').fetchall()
 assert c.execute('select count(*),sum(has_program) from available').fetchone()==(407,347)
 assert c.execute("select count(*) from relation where predicate='aligned'").fetchone()==(684,)
 assert c.execute("select count(*) from steps a join steps b on a.subject=b.subject where a.predicate='tests' and b.predicate='aligned'").fetchone()==(0,)
 assert c.execute("select count(*) from relation where id not in (select relation_id from operand)").fetchone()==(0,)
 for sql in ["update object set caption='rewrite'","delete from event","insert into operand values('absent',0,'role','orphan')"]:
  try:c.execute(sql)
  except sqlite3.IntegrityError:pass
  else:raise AssertionError(sql)
  c.rollback()
 start='source.467a7e1d63f867e10e2f125d0752063b23cfaf30ed800c9d699d451fc50b4933'
 reach=c.execute("""with recursive affected(id) as (values(?) union select s.result from steps s join affected a on a.id=s.subject where s.effect='hard') select kind,count(*) from affected join object using(id) group by kind""",(start,)).fetchall()
 assert dict(reach)=={'program':1,'judgment':5,'generated declaration':5}
 print('Return dependency traversal:',reach)
 c.execute('savepoint simulation')
 for n,state in [(2,'challenged'),(3,'limited')]:
  c.execute("insert into event values(?,?,'demonstration','simulation','example only')",(n,str(n)))
  c.execute("insert into assessment values(?,?,'translation',?,'example only')",(n,start,state))
 for n,want in [(1,None),(2,'challenged'),(3,'limited')]:
  row=c.execute("select verdict from assessments where subject=? and seq<=? and actor='demonstration' order by seq desc limit 1",(start,n)).fetchone()
  assert (row[0] if row else None)==want
 c.execute('rollback to simulation');c.execute('release simulation')
 assert c.execute("select count(*) from event").fetchone()==(1,)
 print('Object counts:',c.execute('select kind,count(*) from object group by kind').fetchall())
 print('PASS integrity, references, append guards, scope counts, as-of controls. Simulated assessments discarded.')
if __name__=='__main__':
 c=sqlite3.connect(':memory:');fill(c);check(c)
 out=P/'evidence.sqlite'
 temp=P/'evidence.next.sqlite'
 assert not temp.exists()
 with sqlite3.connect(temp) as d:c.backup(d)
 d.close();os.replace(temp,out)
