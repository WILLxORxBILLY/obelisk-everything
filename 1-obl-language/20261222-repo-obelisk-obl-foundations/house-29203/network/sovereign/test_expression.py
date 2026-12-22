"""Memory round trips, controls and the historical compatibility boundary. No live changes."""
import itertools,tempfile,json,sqlite3,contextlib
from .runtime import call,token,Path,history,config,private,ROOT,PAIRS,digest,LEGACY
from .expression import initial,extend,trace,Expression
from .kernel import run
from .causal import interventions
def test():
 for readings in itertools.product((None,0,1),repeat=4):
  src=initial()
  for i,b in enumerate(readings):
   if b is not None:src=extend(src,'observe',i,b)
  v=Expression(src)
  assert tuple(v.at(i)for i in range(4))==readings
  if None not in readings:
   term,compact=v.publication()
   assert tuple(run(term['source'])[0]['evaluation'])==tuple(run(compact['source'])[0]['result'])==readings
  else:assert v.publication() is None
 with tempfile.TemporaryDirectory() as tmp:
  path=Path(tmp)
  state=call({'op':'new'},path)
  room=state['room']
  def send(op,i,k,**opts):
   nonlocal state
   state=call(dict(op=op,i=i,key=k,nonce=token(),room=room,version=state['version'],**opts),path)
  for i,b in enumerate((0,1,1,0)):send('observe',i//2,i,bit=b)
  send('exchange',0,0,j=1,reply=2)
  send('exchange',0,1,j=1,reply=3)
  send('publish',0,0)
  for i in (0,1):
   assert [len(trace(state['events'],i,j)['survivors'])for j in (4,5,6)]==[4,2,1]
  assert interventions(state['events'])['minimum']['best']==6
  send('observe',0,0,bit=1)
  assert state['events'][-1]['status']=='refused'
  assert trace(state['events'],0,7)['source']==trace(state['events'],0,8)['source']
  send('observe',0,0,bit=0)
  a=trace(state['events'],0,9)
  b=trace(state['events'],0,8)
  assert a['source']!=b['source'] and a['survivors']==b['survivors']
  assert not list(path.rglob('context'))
  with contextlib.closing(sqlite3.connect(path/'public.sqlite'))as db:
   _,heads,_=history(db,room,config()[1])
   owner=state['owners'][0]
   location=path/room/owner/heads[owner][0]/'memory.obl'
   assert location.read_text()==a['source']
   location.write_text(b['source'])
   try:call(dict(op='audit',room=room),path)
   except ValueError:pass
   else:raise AssertionError('substituted memory accepted')
 print('81 partial states, 16 derivations, prefix recovery, refusal, repetition and substituted memory passed')
def prior():
 with contextlib.closing(sqlite3.connect((ROOT/'public.sqlite').as_uri()+'?mode=ro',uri=True))as db:
  count=0
  for room,contract in db.execute('select id,contract from room where contract=?',(LEGACY,)):
   _,heads,events=history(db,room,contract)
   for i,pair in enumerate(PAIRS):
    k=digest([room,pair])[:16]
    if k not in heads:continue
    assert private(ROOT/room/k,k,heads[k],'emit')['receipt']==trace(events,i,len(events))['receipt']
    count+=1
  print(count,'owner heads in legacy rooms reproduced from public occurrences')
if __name__=='__main__':
 test()
 if (ROOT/'public.sqlite').is_file():prior()
