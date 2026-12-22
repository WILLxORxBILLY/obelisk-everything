"""New event histories. Stores only source, environment and receipt addresses across steps."""
from decision import D,run,sha,binpath
import json,subprocess
P=D/'owners';P.mkdir(exist_ok=True)
initial="""model Encounter { case [w0,w1,w2,w3] }
read unit = [1,1,1,1]
read keyX = [0,1,0,1]
read keyY = [0,0,1,1]
read state0 = unit
qx0 = force(state0,1,keyX)
qy0 = force(state0,1,keyY)
"""
events=[];heads={}
def transition(actor,previous=None,observed=None,sender=None,right=None):
 # Authentication, clock-free order and grants are explicit inputs of this local host.
 if actor in heads:
  if heads[actor]!=previous:return 'stale'
  assert observed is not None or sender is not None
  before=P/(previous+'.obl')
  assert sha(before.read_bytes())==previous
  src=before.read_text();idx=src.count('read state')
  older='state'+str(idx-1)
  if sender:
   if right!=(sender,actor,'X'):return 'denied'
   sent=heads[sender]
   f=P/(sent+'.obl')
   assert sha(f.read_bytes())==sent
   values,_=run(f)
   v=values['qx'+str(f.read_text().count('read state')-1)]
   if v['status']!='forced':return 'undetermined'
   observed=('X',int(v['value']))
  k,b=observed;assert k in ('X','Y') and b in (0,1)
  bit='key'+k if b else 'other(unit,key'+k+')'
  src+=f'read evidence{idx} = {bit}\nread state{idx} = change({older},evidence{idx})\n'
  src+=f'qx{idx} = force(state{idx},1,keyX)\nqy{idx} = force(state{idx},1,keyY)\n'
 else:
  assert previous is None and observed is None and sender is None
  src=initial;idx=0
 key=sha(src.encode());path=P/(key+'.obl')
 path.write_text(src);v,raw=run(path)
 status=v['qx'+str(idx)]['status']
 if status=='infeasible':return 'contradiction'
 assert status in ('forced','free')
 heads[actor]=key
 events.append(dict(seq=len(events),actor=actor,prior=previous,fromActor=sender,fromDigest=heads[sender] if sender else None,right=right,observation=observed,source=key,runDigest=raw,occupied=[i for i,b in enumerate(v['state'+str(idx)]) if b],X=v['qx'+str(idx)],Y=v['qy'+str(idx)]))
 return key
if __name__=='__main__':
 if not __debug__:raise ValueError('run with checks on')
 a,b,c,d=[transition(i) for i in 'ABCD']
 assert a==b==c==d and len(heads)==4
 assert transition('C',c,sender='B',right=('B','C','X'))=='undetermined'
 a=transition('A',a,('X',1));b=transition('B',b,('Y',0))
 assert transition('B',b,sender='A',right=('A','C','X'))=='denied'
 b2=transition('B',b,sender='A',right=('A','B','X'))
 assert transition('B',b,('X',1))=='stale'
 c2=transition('C',c,sender='B',right=('B','C','X'))
 assert events[-1]['occupied']==[1,3] and events[-1]['fromDigest']==b2
 d2=transition('D',d,('X',1));assert d2==c2==a
 c3=transition('C',c2,('X',1))
 assert c3!=c2 and events[-1]['occupied']==events[-2]['occupied']
 assert transition('C',c3,('X',0))=='contradiction' and heads['C']==c3
 # Give the successor a genuinely fresh operation without consulting the old sender.
 del heads['A'];del heads['B']
 c4=transition('C',c3,('Y',1));assert events[-1]['occupied']==[3]
 src=(P/(c4+'.obl')).read_text()
 export=src+'read both = change(keyX,keyY)\nprove force(state3,1,both,1)\nprove derive([keyX,keyY],both)\n'
 (D/'Continue.obl').write_text(export)
 _,final=run(D/'Continue.obl')
 (D/'history.json').write_text(json.dumps(dict(events=events,tail=final,engine=sha(binpath.read_bytes()),equalBodiesDistinctOwners=['A','C','D'],sameSupportDifferentRevisions=[c2,c3],afterDisconnection=c4,passed=['denied','undetermined','stale','contradiction']),indent=1)+'\n')
 print(len(events),final)
