"""One eight-station path, all settings prepared from the initial octet."""
from witness import *
path=[(1,0),(1,2),(1,1),(2,1),(0,1),(0,2),(2,2),(2,0)]
hops=[13,3,2,12,3,12,13,2]
def cycle(key,tmp):
 b=banks[key];word,taps,L,v=common[key]
 lines=['model Cycle {',' port '+fmt(f'p{i}' for i in range(8)),' compare = '+fmt(fmt(B(x,y)for x in b)for y in b),'}']
 roles=[f'p{i}'for i in range(8)];r=b[:];reply=[];calls=[];cols={};answer={}
 def move(ij):
  i,j=divmod(ij,10);a,c=r[i],r[j];out=c^a*B(a,c)
  name='v'+str(len(calls));calls.append([i,j,a,c,B(a,c),out])
  lines.append(f'{name} = turn({roles[i]},{roles[j]})')
  r[j]=out;roles[j]=name;cols[name]=[B(out,u)for u in b]
 for u,hop in zip(path,hops):
  assert r==load(b,*u)
  for c in word:move(c)
  ans=[]
  for q in taps:
   i,j=divmod(q,10);name='t'+str(len(reply))
   lines.append(f'{name} = compare([{roles[i]}],[{roles[j]}])')
   val=B(r[i],r[j]);reply.append(val);ans.append(val);answer[name]=val
  for c in word[::-1]:move(c)
  assert r==load(b,*u)
  move(hop);assert calls[-1][4]==1
 assert r==b and len(calls)==40
 lines.append('read available = [1]')
 for i in range(24):
  lines.append(f'read tap{i} = [t{i}]');answer['tap'+str(i)]=[reply[i]]
 for i,z in enumerate(reply):lines.append(f'prove force(available,1,tap{i},{z})')
 code='\n'.join(lines)+'\n';store(key+'Cycle.obl',code)
 vals=runfile(tmp,code)
 for a,x in cols.items():assert vals[a]['answers']==x
 for a,x in answer.items():assert vals[a]==x
 for i in range(24):
  ctrl=lines[:];ctrl[i-24]='refute '+ctrl[i-24][6:]
  assert runfile(tmp,'\n'.join(ctrl)+'\n',[i])==vals
 Y=[[vals['t'+str(3*j+i)]for i in range(3)]for j in range(8)]
 odd=[[Y[path.index(q)][j]-Y[path.index(neg(q))][j]for q in basis]for j in range(3)]
 decoded=[[sum(x*y for x,y in zip(row,col))for col in zip(*odd)]for row in L]
 assert decoded==[s,C(s)]
 return dict(moves=calls,source=hashit(code),taps=taps,readings=Y,decoded=decoded,odd=odd,hits=sum(t[4]for t in calls))
if __name__=='__main__':
 with tempfile.TemporaryDirectory()as d:
  results={k:cycle(k,Path(d)/'cycle.obl')for k in banks}
 print('Two 40-turn cycles, 48 individually reversed verdicts, E/U hits',*[r['hits']for r in results.values()])
 store('cycles.json',json.dumps(dict(path=path,hops=hops,banks=results),sort_keys=True,separators=(',',':'))+'\n')
