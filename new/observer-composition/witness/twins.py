"""Minimal physical-role vs one delivered event. Finite synchronized history support."""
import json,subprocess,tempfile,os,itertools
from pathlib import Path
from collections import defaultdict
header="""model Twins {
 port [g,left,right]
 compare = [[0,1,1],[1,0,0],[1,0,0]]
}
"""
def produce(name,site):
 a='left' if not site else 'turn(g,left)'
 b='right' if site else 'turn(g,right)'
 target='slot' if site else 'copy'
 s=header+f"""slot = {a}
copy = {b}
received = {target}
back = turn(g,received)
case delivery = [received,back]
case actual = [slot,copy]
read shown = compare(left,delivery)
read whereHit = compare(left,actual)
read nils = [0,0]
read code = [1,0]
prove force(nils,0,other(shown,code),0)
{'prove' if site else 'refute'} force(nils,0,other(whereHit,code),0)
"""
 Path(name+'.obl').write_text(s)
 with tempfile.TemporaryDirectory() as d:
  f=Path(d)/'Model.obl'
  for i in [-1,0,1]:
   body=s.splitlines()
   if i>=0:
    p=i-2
    body[p]=('prove ' if body[p].startswith('refute') else 'refute ')+body[p].split(' ',1)[1]
   f.write_text('\n'.join(body)+'\n')
   proc=subprocess.run([os.environ['B'],'run',str(f)],capture_output=True)
   assert proc.returncode==(0 if i<0 else 2),(proc.stderr[:200],proc.stdout[:280])
   y=json.loads(proc.stdout)['payload']['result']
   assert [j['index'] for j in y['judgments'] if not j['satisfied']]==([] if i<0 else [i])
   v=y['values'];assert v['shown']==[1,0] and v['whereHit']==[site,1-site]
 print(name,v['shown'],v['whereHit'],'2 reversed judgments.')
# Product of two linear paths. Left/right epsilon can be taken at any time.
def path(x,mask):
 a=x['acts'];out=[]
 if x['name']=='silent-wait':out.append('idle' if mask&8 else None)
 for k,(_,src,pilot,dst,read,steps,s,p,q,u,z,v) in enumerate(a):
  out.append(('wire',src,pilot) if mask&1 else None)
  for _ in range(steps):
   out.append(('at',dst) if mask&2 else None)
  out.append(('tap',read) if mask&4 else None)
  if x['name']=='missing-tap' and k==0:out.append(None)
  else:out.append((z,v))
 return out
def sync(a,b):
 seen={(0,0)}
 for i in range(len(a)+1):
  for j in range(len(b)+1):
   if (i,j) not in seen:continue
   if i<len(a) and a[i]==None:seen.add((i+1,j))
   if j<len(b) and b[j]==None:seen.add((i,j+1))
   if i<len(a) and j<len(b) and a[i]==b[j] and a[i]!=None:seen.add((i+1,j+1))
 return (len(a),len(b)) in seen
def atlas():
 trials=json.loads(Path('data.json').read_text())['trials']
 records=[]
 for m in range(16):
  paths=[path(x,m) for x in trials]
  equiv=[]
  for i,p in enumerate(paths):
   row=[]
   for j,q in enumerate(paths):
    v=sync(p,q)
    assert v==([e for e in p if e!=None]==[e for e in q if e!=None])
    if v:row.append(j)
   equiv.append(row)
  records.append(equiv)
 assert len(records[0][0])==7
 assert set(records[15][0])=={0,15}
 # A separate factorized stress test. Reroute both arms together to a copy,
 # substitute a source, skip a tap and inject the matching reply, insert two
 # extra effective acts, insert a wait, or change the chosen elementary basis.
 # All have a common ordinary view, even for the zero launch.
 worlds=list(itertools.product(range(2),repeat=6))
 from experiment import sample,sig,encode
 def record(w):
  split,copy,bypass,extra,wait,frame=w
  src=split
  actual=64 if copy else 26
  p=encode(sample([0]*10,src),*sig(0))
  x=p
  turns=[]
  for _ in range(1+2*extra):
   assert ((x^(x>>4))&1)==1
   x^=17
   turns.append(actual)
  acquired=None if bypass else (x^p,p)
  sent=(17,1) if bypass else acquired
  axes=(1^2 if frame else 1,2)
  assert set([0,*axes,axes[0]^axes[1]])==set(range(4))
  return sent,(src,actual,acquired is not None,len(turns),wait,1 in axes)
 views=[record(w) for w in worlds]
 assert len(set(x for x,u in views))==1 and len(set(u for x,u in views))==64
 for mask in range(64):
  fields=[[u[i] for i in range(6) if mask>>i&1] for x,u in views]
  assert sum(f==fields[0] for f in fields)==2**(6-mask.bit_count())
 Path('pairs.json').write_text(json.dumps(records,separators=(',',':'))+'\n')
 print('All',16*18*18,'synchronized pairs and 64 independent site/pilot/tap/order/frame trials checked.')
if __name__=='__main__':
 produce('Named',1);produce('Shadow',0);atlas()
