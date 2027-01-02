"""Static versus delayed self-application. Ascertain the forced trigger's missing premise."""
from orders import *
import subprocess,os
def main():
 # All sixteen Boolean functions f(d,x). Bit index is 2*d + x.
 # Derive native expressions directly from contact and proposed issue.
 predicates=['model Diagonal { case 4 }','read d = [0,0,1,1]','read x = [0,1,0,1]']
 queries=[]
 for f in range(16):
  bits=[f>>j&1 for j in range(4)]
  predicates+=['read r'+str(f)+' = '+vec(bits)]
  queries+=[(True,f'derive([d,x],r{f})')]
 queries+=[(True,'force(d,1,r12,1)'),(True,'force(d,0,r12,0)')]
 jd=checks('Diagonal',predicates,queries)
 # Actual anti-trigger is d AND NOT x. Check the no-fixed-point obstruction.
 lines=['model Refuse { case 4 }','read d = [0,0,1,1]','read x = [0,1,0,1]',
   'read anti = other(d,change(d,x))','read mismatch = other(x,anti)',
   'read positive = change(d,x)','read start = other(positive,anti)']
 checks('Refuse',lines,[(True,'force(d,1,mismatch,1)'),(False,'force(d,1,mismatch,0)'),
     (False,'force(d,1,positive,1)'),(False,'force(d,1,positive,0)'),
     (True,'force(d,1,start,1)'),(True,'force(d,0,start,0)')])
 # Synthesize exactly the predicate "all fixed points fire and there is at least one".
 slots=[];counts=Counter()
 for f in range(16):
  z=(f>>2)&1;o=f>>3
  eq=[i for i in (0,1)if (f>>(2+i))&1==i]
  counts[tuple(eq)]+=1;slots.append(dict(mask=f,off=z,on=o,equilibria=eq,forced=int(eq==[1]),formula=jd[f]['evidence']['formula']))
 h=['model Summary { case 16 }']+['read '+k+' = '+vec(t[k]for t in slots)for k in ('off','on','forced')]
 summary=checks('Condition',h,[(True,'derive([off,on],forced)'),(False,'covers([off],forced)'),(False,'covers([on],forced)'),
    (True,'force(change(off,on),1,forced,1)'),(True,'force(change(off,on),0,forced,0)')])
 assert len(counts)==4 and set(counts.values())=={4}
 req=dict(op='finite',input=dict(records=[0]*16,targets=[t['forced'] for t in slots],probes=[[t[k]for t in slots]for k in ('off','on')]))
 reply=json.loads(subprocess.check_output([os.environ['FINITE']],input=json.dumps(req).encode()+b'\n'))
 assert reply['repair']['minimum']==2
 save('diagonal',dict(cases=slots,condition=summary[0]['evidence'],core_request=req,core_reply=reply))
 # Dependency is obtained from noncommutation of actual native maps, not geometric guesses.
 N=[sum(1<<j for j in range(12)if word([i,j])!=word([j,i])) for i in range(12)]
 assert set(map(weight,N))=={4}
 solutions=[[]for _ in range(1024)]
 for x in range(4096):
  # Determine all rules satisfying this support by filling the unobserved truth table slots.
  need=[0,0]
  for i,m in enumerate(N):
   v=x>>i&1;need[v]|=1<<(5*v+weight(x&m))
  if need[0]&need[1]:continue
  free=1023^(need[0]|need[1]);z=free
  while True:
   solutions[z|need[1]].append(x)
   if z==0:break
   z=(z-1)&free
 hist=Counter();records=[]
 for f,sol in enumerate(solutions):
  low=f&1;hi=f>>9
  assert (0 in sol)==(low==0) and (4095 in sol)==bool(hi)
  key='empty_allowed' if 0 in sol else 'inconsistent' if not sol else 'all_only' if sol==[4095] else 'all_and_mixed' if 4095 in sol else 'mixed_only'
  hist[key]+=1
  if len(sol)==1:assert sol[0] in (0,4095)
  records.append([f,key,len(sol),next((x for x in sol if x not in (0,4095)),None)])
 # Independent direct truth table.
 r=Counter()
 for x in range(4096):
  for f in range(1024):
   if all((f>>(5*(x>>i&1)+weight(x&m)))&1==x>>i&1 for i,m in enumerate(N)):r[f]+=1
 assert all(r[f]==len(sol)for f,sol in enumerate(solutions))
 save('feedback',dict(neighbors=N,counts=dict(hist),records=records))
 print('16 single rules, both hot cofactors needed, 1024 network rules',dict(hist))
if __name__=='__main__':main()
