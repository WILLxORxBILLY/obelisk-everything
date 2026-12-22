from .runtime import call,token
from .causal import interventions
from pathlib import Path
import tempfile
def compare():
 with tempfile.TemporaryDirectory()as root:
  for mutual in (True,False):
   r=call(dict(op='new'),Path(root))
   def act(op,i,k,**kw):
    nonlocal r
    r=call(dict(op=op,i=i,key=k,room=r['room'],nonce=token(),version=r['version'],**kw),Path(root))
   for k,b in enumerate([0,1,1,0]):act('observe',k//2,k,bit=b)
   for k in range(2):
    if mutual:act('exchange',0,k,j=1,reply=k+2)
    else:act('share',1,k+2,j=0)
   for op,i,expected in [('publish',0,6),('probe',0,3 if mutual else 2),('publish',1,6 if mutual else 0)]:
    act(op,i,2)
    m=interventions(r['events'])['minimum']
    print(mutual,op,i,m['best'],m['solutions'])
    assert m['best']==expected and m['worlds']==64
if __name__=='__main__':compare()
