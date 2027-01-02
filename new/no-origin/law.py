"""Ask the original Rust evaluator for the turn update with NO charge input."""
from source import checks,data,vec
from itertools import product
from operator import xor
import json,ast
def save(k,v):
 (data/(k+'.json')).write_text(json.dumps(v,indent=1)+'\n')
def main():
 # Use three separate profiles in a universal
 # 6-dimensional symplectic table even when the induced form degenerates.
 rows=[2,1,8,4,32,16]
 def term(v):
  from functools import reduce
  return reduce(lambda a,b:f'other({a},{b})',[f'p{i}'for i in range(6) if v>>i&1])
 # Third slot Z=p0. X=p2 + old*p1. A=p4 + cross*p1 + contact*p3.
 h=['model Learn { port [p0,p1,p2,p3,p4,p5] compare = '+vec(rows)+' }','line openpair = line(p0,p1)']
 table=[]
 for i in range(8):
  x=term(4+2*(i&1));a=term(16+(i&2)+2*(i&4))
  h+= [f'case target{i} = [{x}]']
  table.append([x,a,f'compare({a},target{i})',f'turn({a},{x})'])
 for j,s in [(0,'before'),(1,'actors'),(3,'after')]:h+=['case '+s+' = '+vec(t[j]for t in table)]
 h+=['read old = compare(p0,before)','read cross = compare(p0,actors)',
     'read contact = '+vec((i>>2)&1 for i in range(8)),'read fresh = compare(p0,after)','read nil = [0]']
 tests=[(True,'derive([old,cross,contact],fresh)'),(False,'covers([old,cross],fresh)'),
        (False,'covers([old,contact],fresh)'),(False,'covers([cross,contact],fresh)')]
 tests+=[(True,f'force(nil,0,{r},{i>>2})') for i,(_,_,r,_)in enumerate(table)]
 jd=checks('Learn',h,tests)
 formula=jd[0]['evidence']['formula']
 def ev(n,j):
  if isinstance(n,ast.Constant):return n.value
  return {'read':lambda k:(j>>k)&1,'other':xor,'change':int.__and__,'bit':int}[n.func.id](*(ev(t,j) for t in n.args))
 rule=[ev(ast.parse(formula,mode='eval').body,j) for j in range(8)]
 assert rule==[0,1,0,1,0,1,1,0]
 save('rule',dict(rule=rule,formula=formula))
 (data/'rule.txt').write_text(' '.join(map(str,rule))+'\n')
 print('Rust turn and derive',rule)
if __name__=='__main__':main()
