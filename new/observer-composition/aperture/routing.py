"""Adversarial word spaces, using ONLY unsigned maps on the three preparations."""
from trit import *
from collections import Counter
from itertools import combinations

def act(w,inp):
 p=bytes(inp)
 for a in w:p=bytes(T(a,y)for y in p)
 return p
def unrestricted(inp,goal,alphabet):
 def ways(state):
  d={state:[1,'']}
  for _ in range(5):
   new={}
   for s,(n,w)in sorted(d.items(),key=lambda t:t[1][1]):
    for j,a in enumerate(alphabet):
     b=act([a],s)
     new.setdefault(b,[0,w+str(j)])[0]+=n
   d=new
  return d
 A,C=ways(inp),ways(goal)
 return [sum(A[s][0]*C[s][0]for s in A if s in C),min(A[s][1]+C[s][1][::-1]for s in A if s in C)]
def analyse(bank):
 z,d,x,y=bank[:4]
 inp=bytes([y,y^d^z,y^d])
 arms=([17,64,34,162]if bank==E else [62,46,128,64])
 actor={'U':arms[:2],'V':arms[2:],'Z':[z,d]}
 grid={}
 for s in product(range(2),repeat=10):
  t=tuple(v[k]for v,k in zip(map(actor.get,G),s))
  grid[''.join(map(str,s))]=act(t,inp)
 result=dict(arms=arms,inp=list(inp),maps=len(set(grid.values())),responses=list(map(list,grid.values())),tests=[])
 for flag in [0,1]:
  goal=act([z] if flag else [],inp)
  counts=Counter(sum(1<<i for i in range(3)if b[i]!=goal[i])for b in grid.values())
  def read(v):return tuple(B(v[i],j)for i in range(3)for j in bank)
  P=read(goal)
  clauses={tuple(i for i,(a,b)in enumerate(zip(P,read(v))) if a!=b)for v in grid.values()if v!=goal}
  clauses=sorted(map(set,clauses),key=len)
  panel=next(c for j in range(1,25)for c in combinations(range(24),j)if all(not f.isdisjoint(c)for f in clauses))
  winners=[s for s in grid if grid[s]==goal]
  assert len(panel)==5 and len(winners)==[18,1][flag]
  any6=unrestricted(inp,goal,[z,d]+arms)
  assert act([[z,d,*arms][int(i)] for i in any6[1]],inp)==goal
  print(bank[0],flag,'typed',len(winners),'untyped',any6,'bad row masks',sorted(counts.items()),'minimum',panel)
  result['tests'].append(dict(goal=list(goal),mask=[counts[i]for i in range(8)],panel=panel,winners=winners,any6=any6))
 assert result['tests'][1]['winners']==['1101111011']
 # Every solo launch has an indistinguishable even full-path imposter.
 s='1101111011'
 letters=[actor[c][int(j)]for c,j in zip(G,s)]
 twins=[]
 for y0 in inp:
  def trail(t):
   v=y0;path=[v]
   for u in t:v=T(u,v);path.append(v)
   return path
  twins.append([i+1 for i,c in enumerate(G) if trail(letters)==trail(letters[:i]+[actor[c][1-int(s[i])]]+letters[i+1:])])
  assert twins[-1]
 result['indistinguishable']=twins
 return result

if __name__=='__main__':
 Path('routing.json').write_text(json.dumps({k:analyse(m)for k,m in [('E',E),('U',U)]},separators=(',',':'))+'\n')
