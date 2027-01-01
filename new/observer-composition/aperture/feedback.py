"""One earlier comparison supports a causal rival for every single launch.
We realize the two branches as native continuations of a common native prefix.
Selection between live role addresses belongs to the external interface."""
import re
from trit import *
def policy(name):
 return (1,(2,3)) if name=='E' else (3,(6,9))

def choose(file,bank,config,calls,tmp):
 tap,choices=policy(file[0])
 steps=calls['trace']
 k=calls['ends']['split']
 baseline=Path('runs/T'+file+'.obl').read_text()
 def evalPrefix(raw):
  tmp.write_text(raw)
  data=json.loads(subprocess.check_output([os.environ['B'],'run',str(tmp)]))['payload']
  assert data['input']['source_sha256']==hashlib.sha256(raw.encode()).hexdigest()
  return data['result']['values']
 # Deliver only the result of one comparison from the actually run prefix.
 rows=baseline.splitlines()
 names=['p'+str(i)for i in range(8)]
 n=k+tap-1
 for j,(_,r0,*_)in enumerate(steps[:n]):names[r0]='v'+str(j)
 a=steps[n][0]
 ask='reply = compare(['+names[a]+'],['+names[3]+'])'
 prefix='\n'.join(rows[:4+n]+[ask,rows[4+n]])+'\n'
 bit=evalPrefix(prefix)['reply']
 assert bit==steps[n][4]
 changed=choices[bit]
 assert tap<changed
 # In the ten visits, replace only this choice. Use it again in reverse.
 i0=k+changed-1
 swap={config[1]:config[0],config[3]:config[2],0:1}
 names=['p'+str(i)for i in range(8)]
 v=bank[:];trace=[];cols={};lines=[];t=0
 for line in rows:
  hit=re.fullmatch(r'v(\d+) = turn\((\w+),(\w+)\)',line)
  if hit:
   i,j,a0,b0,h,c=steps[t]
   assert int(hit[1])==t and (hit[2],hit[3])==(names[i],names[j])
   if t==n:lines.append(ask)
   if t in (i0,len(steps)-1-i0):
    i=swap[i]
    assert v[i]!=a0 and not B(v[i],b0) and not h
    line=f'v{t} = turn({names[i]},{names[j]})'
   assert v[j]==b0 and T(v[i],v[j])==c
   trace.append([i,j,v[i],v[j],h,c])
   v[j]=c;names[j]='v'+str(t)
   cols[names[j]]=[B(x,c)for x in bank]
   t+=1
  lines.append(line)
 assert v==bank and t==len(steps)
 raw='\n'.join(lines)+'\n'
 assert raw.startswith(prefix)
 out=Path('runs/F'+file+'.obl')
 if '--record'in sys.argv:out.write_text(raw)
 assert out.read_text()==raw
 tests={'reply':bit}
 for i,d in enumerate(calls['reply']):
  tests['bit'+str(i)]=d;tests['port'+str(i)]=[d]
 ev=execute(tmp,raw,cols,tests,trace)
 assert evalPrefix(raw)==evalPrefix(baseline.replace(rows[4+n],ask+'\n'+rows[4+n],1))
 return dict(tap=tap,reply=bit,change=changed,source=ev['source'],values=ev['values'])
if __name__=='__main__':
 cases=json.loads(Path('trit.json').read_text())['cases']
 res={}
 with tempfile.TemporaryDirectory()as d:
  for bank,m,tag in [(E,[4,6,5,7],'E'),(U,[4,5,7,6],'U')]:
   for x,y in product(range(3),repeat=2):
    key=tag+str(x)+str(y)+'11'
    res[key]=choose(key,bank,m,cases[key],Path(d)/'trial.obl')
   print(tag,'(reply,changed visit)',sorted(set((v['reply'],v['change'])for k,v in res.items()if k[0]==tag)))
 Path('feedback.json').write_text(json.dumps(res,separators=(',',':'))+'\n')
 print('18 native prefix-selected rivals, matching all grade rows, forward and reverse, and 36 individual verdict reversals.')
