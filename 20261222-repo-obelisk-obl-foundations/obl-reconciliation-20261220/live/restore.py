"""New handoff trial. Process-local fixture, ordinary SQLite, simulated interruption, no remote effects."""
from decision import D,binpath,run,sha
import json,sqlite3,os,subprocess,sys,tempfile
def packed(x):return json.dumps(x,sort_keys=True,separators=(',',':')).encode()
def execute(root,stop):
 request=json.loads((root/'input.json').read_bytes())
 e=request['event'];db=sqlite3.connect(root/'state.sqlite')
 who,head,blob=db.execute('select * from current').fetchone()
 if e['owner']!=who or not request['grant']:return 'denied'
 if request['law']!='continue-1' or request['engine']!=sha(binpath.read_bytes()):return 'edition'
 already=db.execute('select request,reply from receipts where id=?',(e['id'],)).fetchone()
 if already:
  if packed(e)!=already[0]:return 'divergent'
  return json.loads(already[1])
 if e['head']!=head:return 'stale'
 src=(root/'after.obl').read_bytes()
 if sha(src)!=blob:return 'mismatched source'
 if e['observation']!=['Y',1]:return 'unsupported'
 nxt=src+b'read evidence3 = keyY\nread state3 = change(state2,evidence3)\nqx3 = force(state3,1,keyX)\nqy3 = force(state3,1,keyY)\nread fresh = other(keyX,keyY)\nprove force(state3,1,fresh,0)\n'
 p=root/(sha(nxt)+'.obl')
 p.write_bytes(nxt)
 values,h=run(p)
 assert values['state3']==[0,0,0,1]
 result=dict(head=sha(packed([head,e,sha(nxt)])),owner=who,source=sha(nxt),receipt=h,observation=e['observation'],state=values['state3'])
 if stop==1:os._exit(41)
 db.execute('begin immediate')
 assert db.execute('update current set head=?,blob=? where head=?',(result['head'],sha(nxt),head)).rowcount==1
 if stop==2:os._exit(42)
 db.execute('insert into receipts values(?,?,?)',(e['id'],packed(e),packed(result)))
 if stop==3:os._exit(43)
 db.commit()
 if stop==4:os._exit(44)
 return result
if len(sys.argv)>1:
 print(json.dumps(execute(__import__('pathlib').Path.cwd(),int(sys.argv[1]))))
 sys.exit()
from pathlib import Path
history=json.loads((D/'history.json').read_bytes())
c=history['events'][9];assert c['actor']=='C'
# Private capsule at the last C state before Y arrives.
prior=[e for e in history['events'][:10] if e['actor']=='C']
head=sha(packed(prior))
source=(D/'owners'/(c['source']+'.obl')).read_bytes()
envelope=dict(engine=history['engine'],law='continue-1',grant=True,event=dict(id='C-request-1',owner='C',head=head,observation=['Y',1]))
snapshots=[]
for stop in range(5):
 with tempfile.TemporaryDirectory(dir=D) as t:
  r=Path(t);(r/'after.obl').write_bytes(source)
  db=sqlite3.connect(r/'state.sqlite')
  db.executescript('create table current(owner text,head text,blob text); create table receipts(id text primary key,request blob,reply blob);')
  db.execute('insert into current values(?,?,?)',('C',head,sha(source)));db.commit();db.close()
  def attempt(req,cut=0):
   (r/'input.json').write_bytes(packed(req))
   a=subprocess.run([sys.executable,'-B',str(Path(__file__).resolve()),str(cut)],capture_output=True,cwd=r)
   assert a.returncode==(40+cut if cut else 0),a.stderr
   if not cut:return json.loads(a.stdout)
  e=envelope['event']
  assert attempt({**envelope,'grant':False})=='denied'
  assert attempt({**envelope,'engine':'different'})=='edition'
  (r/'after.obl').write_bytes(source+b' ')
  assert attempt(envelope)=='mismatched source'
  (r/'after.obl').write_bytes(source)
  initial=attempt(envelope,stop)
  db=sqlite3.connect(r/'state.sqlite')
  cnt=db.execute('select count(*) from receipts').fetchone()[0]
  assert cnt==int(stop in (0,4))
  out=attempt(envelope)
  assert (initial is None or out==initial) and attempt(envelope)==out
  assert attempt({**envelope,'grant':False})=='denied'
  assert attempt({**envelope,'event':{**e,'id':'C-request-2'}})=='stale'
  assert attempt({**envelope,'event':{**e,'observation':['Y',0]}})=='divergent'
  assert db.execute('select count(*) from receipts').fetchone()[0]==1
  assert db.execute('select head from current').fetchone()==(out['head'],)
  assert db.execute('pragma integrity_check').fetchone()==('ok',)
  db.close()
  snapshots.append(dict(stop=stop,committedBeforeRetry=cnt,after=out))
  assert out==snapshots[0]['after']
  if stop==0:(D/'Restored.obl').write_bytes((r/(out['source']+'.obl')).read_bytes())
(D/'restore.json').write_text(json.dumps(dict(envelope=envelope,snapshots=snapshots),indent=1))
print([(s['stop'],s['committedBeforeRetry']) for s in snapshots])
