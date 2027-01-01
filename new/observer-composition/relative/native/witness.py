"""Emit the literal E/U contacts, reconstruct the contrasts and test causal alternatives."""
from itertools import product,combinations
from pathlib import Path
from hashlib import sha256
import json,os,sys,tempfile,subprocess
if not __debug__:raise RuntimeError('require assertions')
banks={'E':[1,2,4,8,16,32,64,128],'U':[14,13,11,7,16,32,64,128]}
rows=[22,41,73,134,97,146,148,104]
def B(x,y):return sum((x>>i&1)*(r&y).bit_count()for i,r in enumerate(rows))&1
def fmt(x):return '['+','.join(map(str,x))+']'
def hashit(x):return sha256(x.encode()).hexdigest()
def store(name,t):
 if '--record' in sys.argv:Path(name).write_text(t)
 assert Path(name).read_text()==t,name
def neg(p):return tuple(-i%3 for i in p)
basis=[(1,0),(0,1),(1,1),(1,2)]
domain=basis+list(map(neg,basis))+[(0,0)]
def load(bank,x,y):
 a,b,h,k=bank[:4]
 P=[a,b,a^b]
 return bank[:2]+[P[x]^b^h,P[y]^a^k]+bank[4:]
def C(t):
 a,b,c,d=t
 return [-c-d,-c+d,a+b,a-b]
s=[1,0,1,-1];D=[1,0,0,1]
# Ordered write labels i*10+j and tap labels, signed-excess decoder and expected first row.
common={
'E':([42,23],[23,13,3],[[2,-1,2],[3,-1,1]],s),
'U':([72,23],[35,23,3],[[-1,-1,-1],[-1,-2,0]],s)}
families={'Code':common,'Switch':common,
 'Direct':{'E':([1,20,40,3],[34,13,23],[[1,0,0],[0,-1,-1]],s),
           'U':([12,20,30],[6,1,7],[[-1,0,0],[0,1,-1]],s)},
 'Pair':{'E':([52,32,23],[12,13],[[1,0],[0,-1]],[1,0,-1,0]),
         'U':([42,23,32],[13,25],[[1,0],[0,-1]],[0,1,-1,0])},
 'Fixed':{'E':([13,34,40,20],[6,3],[[-1,0],[0,1]],D),
          'U':([24,41,63],[23,13],[[1,0],[0,-1]],D)},
 'Shear':{b:([32,12,2,32,2,12,32,12],[2,12,3,13],[],[])for b in banks}}
def emit(name,key,launch,flags=None,stop=None):
 b=banks[key]
 word,taps,weights,target=families[name][key]
 x,y=launch
 role=[f'p{i}' for i in range(8)]
 source=['model Contact {',' port '+fmt(role),' compare = '+fmt(fmt(B(z,t)for t in b)for z in b),'}']
 roster=b[:];checks={};profiles={};moves=[];data=[];outs=[];seen=[];cuts=[]
 def pop(v):
  i,j=divmod(v,10);assert i!=j
  a,c=roster[i],roster[j]
  after=c^a*B(a,c)
  q='v'+str(len(moves))
  source.append(f'{q} = turn({role[i]},{role[j]})')
  role[j]=q;roster[j]=after
  profiles[q]=[B(after,u)for u in b]
  moves.append([i,j,a,c,B(a,c),after])
 def tap(v):
  i,j=divmod(v,10)
  q='a'+str(len(data))
  source.append(f'{q} = compare([{role[i]}],[{role[j]}])')
  ans=B(roster[i],roster[j]);checks[q]=ans;data.append([len(moves),v,ans])
  return q,ans
 def run(w):
  for v in w:pop(v)
 def raw():return '\n'.join(source)+'\n'
 prep=([2,12],[],[2])[x]+([],[13,3],[13])[y]
 run(prep)
 for k,u in enumerate([launch,neg(launch)]):
  if k:run([2,3])
  initial=load(b,*u);assert initial==roster
  start=len(moves);actual=word[:]
  if name=='Switch':
   n,z=tap(12 if key=='E' else 26)
   if k==stop:return raw(),n
   assert flags[k]==z
   if z==(key=='U'):actual[0]=12 if key=='E' else 52
  run(actual)
  if name=='Shear':assert roster==load(b,(u[0]+u[1])%3,u[1])
  keys=[];reply=[]
  for label in taps:
   n,z=tap(label);keys.append(n);reply.append(z)
  outs.extend(keys);seen.append(reply)
  run(actual[::-1])
  assert initial==roster
  cuts.append([start,len(moves),actual])
 run([3,2]);run(prep[::-1]);assert roster==b
 source.append('read available = [1]')
 for i,q in enumerate(outs):
  r='tap'+str(i);source.append('read '+r+' = ['+q+']');checks[r]=[checks[q]]
 claims=[f'prove force(available,1,tap{i},{checks[q]})'for i,q in enumerate(outs)]
 source.extend(claims)
 return raw(),profiles,checks,dict(turns=len(moves),hits=sum(v[4]for v in moves),moves=moves,taps=data,raw=seen,cuts=cuts,source=hashit(raw())),len(claims)
def runfile(tmp,code,fails=None):
 tmp.write_text(code);p=subprocess.run([os.environ['B'],'run',str(tmp)],capture_output=True)
 assert p.returncode==(2 if fails else 0),(p.stderr,p.stdout[:500])
 a=json.loads(p.stdout)['payload'];assert a['input']['source_sha256']==hashit(code)
 r=a['result'];assert r['space']==dict(ports=8,rank=8,generated_profiles=256)
 assert [j['index']for j in r['judgments'] if not j['satisfied']]==(fails or [])
 return r['values']
def native():
 report={};count=flips=prefixes=0
 with tempfile.TemporaryDirectory()as d:
  tmp=Path(d)/'trial.obl'
  for name,fam in families.items():
   for key,(w,idx,L,v) in fam.items():
    trials=[];mat=[]
    for i,u in enumerate(basis+[(0,0)]):
     flags=[]
     if name=='Switch':
      for k in range(2):
       raw,n=emit(name,key,u,flags,k)
       flags.append(runfile(tmp,raw)[n]);prefixes+=1
     code,profiles,checks,r,n=emit(name,key,u,flags)
     if i==0:store(key+name+'.obl',code)
     vals=runfile(tmp,code);count+=1
     for a,x in profiles.items():assert vals[a]['answers']==x
     for a,x in checks.items():assert vals[a]==x
     lines=code.splitlines(True)
     for j in range(n):
      ctrl=lines[:];ctrl[-n+j]='refute '+ctrl[-n+j][6:]
      assert runfile(tmp,''.join(ctrl),[j])==vals
      flips+=1
     trials.append(r)
     diff=[a-b for a,b in zip(*r['raw'])]
     ans=[sum(a*b for a,b in zip(z,diff))for z in L]
     if i==4:assert not any(diff)
     else:mat.append(ans)
     if name=='Switch':
      orig=report[key+'Code']['cases'][i]
      # Compare every recipient, guard, return and read. The actuator may differ on a miss.
      assert [a[3:]for a in orig['moves']]==[a[3:]for a in r['moves']]
      assert orig['raw']==r['raw']
    result=[list(x)for x in zip(*mat)]
    if name!='Shear':assert result==[v,C(v)],(name,key,result)
    report[key+name]=dict(word=w,pairs=idx,decode=L,expected=result,cases=trials)
 print('Native panels',count,'flipped judgments',flips,'causal prefixes',prefixes)
 return report
if __name__=='__main__':
 store('traces.json',json.dumps(native(),sort_keys=True,separators=(',',':'))+'\n')
