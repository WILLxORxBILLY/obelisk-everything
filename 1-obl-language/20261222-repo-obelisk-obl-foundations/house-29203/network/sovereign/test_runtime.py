from .runtime import *
from .causal import interventions,joins,fresh,cone
from .kernel import support
import itertools,tempfile,concurrent.futures
def test():
 with tempfile.TemporaryDirectory()as tmp:
  path=Path(tmp)
  def send(op,i=0,key=0,**kw):
   nonlocal state
   request=dict(op=op,i=i,key=key,version=state['version'],nonce=token(),room=state['room'],**kw)
   state=call(request,path)
   assert call(request,path)==state
   return state['events'][-1]
  state=call({'op':'new'},path)
  prior=state['room']
  assert len(set(state['owners']))==4
  assert send('probe')['force']=='free'
  assert send('share',j=1)['status']=='refused'
  for i,b in enumerate([0,1,1,0]):send('observe',i//2,i,bit=b)
  assert send('share',j=3)['status']=='refused'
  assert send('publish')['status']=='refused'
  assert send('observe',key=1,bit=0)['status']=='refused'
  assert send('probe',key=1)['value']==1
  send('observe',2,3,bit=1)
  assert send('exchange',1,2,j=2,reply=3)['status']=='refused'
  assert send('probe',2,2)['force']=='free'
  request=dict(op='exchange',i=0,j=1,key=0,reply=2,version=state['version'],room=prior,nonce=token())
  try:call(request,path,True)
  except RuntimeError:pass
  else:raise AssertionError
  assert call(dict(room=prior,op='audit'),path)==state
  send('exchange',0,0,j=1,reply=2)
  assert send('probe',1,0)['value']==0
  send('exchange',0,1,j=1,reply=3)
  assert send('publish',0)['program']['formula']=='other(x,y)'
  assert send('publish',1)['program']['formula']=='other(x,y)'
  assert call(dict(room=prior,op='audit'),path)==state
  with concurrent.futures.ThreadPoolExecutor(2) as pool:
   jobs=[pool.submit(call,dict(request,version=state['version'],nonce=token()),path)for _ in range(2)]
   assert sum(job.exception() is None for job in jobs)==1
  for msg in [dict(op='status',room='0'*32),dict(request,version=10000),dict(request,i=-1),dict(request,op='dump')]:
   try:call(msg,path)
   except ValueError:pass
   else:raise AssertionError
  state=call({'op':'new'},path)
  assert send('probe')['force']=='free'
  for i,b in enumerate([0,1,1,0]):send('observe',i//2,i,bit=b)
  send('exchange',0,0,j=1,reply=2)
  send('exchange',0,1,j=1,reply=3)
  send('publish')
  c=interventions(state['events'])
  assert c['minimum']['best']==6 and c['minimum']['worlds']==64
  print('Atomic exchange, refusal, crash rollback, independent rooms, race, stale and duplicate receipts, causal test passed',flush=True)
  for i in range(2):
   for k in range(2):
    e=send('proposal',i,k)
    assert 'candidate' in e and e['test'] in ['confirmed','contradicted'],e
    assert call(dict(room=state['room'],op='audit'),path)==state
  assert send('publish')['program']['formula']=='other(x,y)'
  print('Two local model sessions, two prompts each, cross-restart restoration and isolation of proposals from evidence passed',flush=True)
  db=connect(path)
  db.execute("update tx set body='{}' where room=? and seq=1",(state['room'],));db.close()
  try:call(dict(op='status',room=state['room']),path)
  except ValueError:pass
  else:raise AssertionError
  for p in itertools.product([0,1,None],repeat=4):
   cells,_=support({str(i):c for i,c in enumerate(p)if c!=None})
   assert [int(c['value']) if c['status']=='forced' else None for c in cells]==list(p)
   if None not in p:assert synth(list(p))['paid']==(sum(p)%2)
  for f in [joins,cone,fresh]:f()
  print('81 supports, 16 truth functions, chain corruption and three causal studies passed')
if __name__=='__main__':test()
