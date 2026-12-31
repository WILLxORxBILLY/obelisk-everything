"""Generate the scalar-only aperture program. Instrument internal values for tests."""
from check import A,B,P,charge,hit,turn
from pathlib import Path
import subprocess,os,tempfile,json,hashlib
def vect(X):
 return '['+','.join(map(str,X))+']'
def run(f,first,last,folder,save):
 names=['u','v','w','t','a','b','c','d']
 inputs=P+f
 lines=['model Anonymous {',' port '+vect(names),' compare = '+vect([vect([hit(x,y) for y in inputs]) for x in inputs]),'}','nilp = other(u,u)']
 words=[(9,1,0),(9,2,0),(10,9,0),(10,3,0),
        (11,5+first,0),(11,9,1),(11,5+first,0),
        (11,1,1),(11,10,1),(11,1,0),
        (12,5+last,0),(12,11,1),(12,5+last,0)]
 cmd=words+words[::-1]
 x=[0]+list(inputs)+[0]*4;boot=x[:]
 n=['nilp']+names+['nilp']*4
 samples=[];states=[]
 for k,(d,a,g) in enumerate(cmd,1):
  assert d!=a
  if g:assert charge(x[a])
  x[d]=turn(x[a],x[d]) if g else x[d]^x[a]
  op='turn' if g else 'other'; name='step'+str(k)
  lines.append(f'{name} = {op}({n[a]},{n[d]})');n[d]=name
  samples.append(n[d]);states.append(x[d])
  if k==13:
   lines+=['case release = '+vect([n[12]]),'read edge = compare('+n[9]+',release)']
   result=hit(x[9],x[12])
 assert x==boot
 assert result==((f==B)^(last==(0 if first>=2 else 2)))
 lines+=['case trace = '+vect(samples)]
 for i,key in enumerate(names):
  lines.append(f'read col{i} = compare({key},trace)')
 lines+=['read null = [0]',('prove' if f==A else 'refute')+' force(null,0,edge,0)']
 target=folder/'Anon.obl'
 for reverse in (False,True):
  raw=('\n'.join(lines)+'\n')
  if reverse:
   raw=raw.replace('prove force','refute force') if f==A else raw.replace('refute force','prove force')
  target.write_text(raw)
  if not reverse and save:Path(save+'.obl').write_text(raw)
  p=subprocess.run([os.environ['B'],'run',str(target)],capture_output=True)
  assert p.returncode==2*(reverse^(last==(0 if first>=2 else 2))),(p.stderr[:128],p.stdout[:256])
  q=json.loads(p.stdout)['payload']
  assert q['input']['source_sha256']==hashlib.sha256(raw.encode()).hexdigest()
  data=q['result']['values'];assert data['edge']==[result]
  for i,u in enumerate(inputs):
   assert data['col'+str(i)]==[hit(u,t) for t in states]
 return cmd,states,result
def main():
 with tempfile.TemporaryDirectory() as d:
  K=[];ok=0
  for f in (A,B):
   for i in range(4):
    for j in range(4):
     name=('Cube' if f==A else 'Rival') if i==j==0 else ('Drift' if f==A and i==0 and j==2 else None)
     cmd,states,y=run(f,i,j,Path(d),name)
     ok+=int((f==B)==y)
     K.append(states)
  assert ok==24
 print('All 32 contact pairs and 32 judgment reversals. Exactly 24 successes and 8 drift errors.')
 print('Directed routes per fixed path',len({(d,a) for d,a,g in cmd}),'commands',len(cmd),'turns',sum(g for d,a,g in cmd),'maximum slot alphabet',max(len(set(col)) for col in zip(*K)))
if __name__=='__main__':main()
