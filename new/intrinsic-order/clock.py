"""Price order information missing from the unnumbered eight-port cube."""
from swap import *
from itertools import permutations
import subprocess,os
def category(t):
 return {min(c,tuple(1-v for v in c)) for c in t}
def finite(tag,cols,record=None):
 req=dict(op='finite',input=dict(records=record or [0]*48,targets=list(range(48)),probes=cols))
 reply=json.loads(subprocess.check_output([os.environ['FINITE']],input=json.dumps(req).encode()+b'\n'))
 save(tag+'Core',dict(request=req,reply=reply))
 return reply['repair']['minimum']
def main():
 spec=json.loads((data/'swaps.json').read_text())
 g=[spec['rows'][a]for a in E]
 V=range(8)
 group=[p for p in permutations(V)if all((g[i]>>j&1)==(g[p[i]]>>p[j]&1)for i,j in combinations(V,2))]
 assert len(group)==48
 extensions=[[sum(1<<p[j] for j in V if x>>j&1)for x in range(256)]for p in group]
 reports={}
 for key in ('Ports','Full'):
  A=spec[key]['acts']
  orbits=sorted({tuple(sorted({perm[x]for perm in extensions}))for x in A})
  assert sum(map(len,orbits))==len(A)
  reports[key]=dict(orbits=orbits,unorientable=sum(len(o)*(len(o)-1)//2 for o in orbits))
  print(key,len(orbits),'orbits, forced ties',reports[key]['unorientable'])
 # Each completion gives an externally oriented lexicographic ranking, not a turn-issued event.
 pairs=list(combinations(V,2))
 cols=[tuple(int(p[a]<p[b])for p in group)for a,b in pairs]
 keep=[];seen=set()
 for ab,c in zip(pairs,cols):
  k=next(iter(category([c])))
  if k not in seen:keep.append(ab);seen.add(k)
 fixed=[cols[pairs.index(ab)] for ab in keep]
 assert len(fixed)==13
 # Core has a twelve-column cap. Partition all choices on the last column.
 prices=[finite('Omit',fixed[:-1]),1+finite('Keep',fixed[:-1],fixed[-1])]
 assert min(prices)==9
 print('Fixed conditional minima',prices)
 basis=[i for i,(a,b)in enumerate(keep)if (a^b).bit_count()<=2]
 assert len(basis)==9
 # Even after retaining every other class, each of those nine is essential.
 h=['model Frames { case 48 }','read rank = '+vec(range(48)),'read static = '+vec([0]*48)]
 names=[f'q{i}'for i in range(13)]
 h+=['read '+k+' = '+vec(c) for k,c in zip(names,fixed)]
 tests=[(False,'covers([static],rank)'),(True,'covers('+vec(names[i]for i in basis)+',rank)')]
 tests +=[(False,'covers('+vec(k for j,k in enumerate(names)if j!=i)+',rank)')for i in basis]
 res=checks('Fixed',h,tests)
 # Adaptive policy. Recover the minimum vertex then ask about three of its neighbours.
 def transcript(p):
  signs=[int(p[0]>p[1<<i])for i in range(3)]
  low=sum(b<<i for i,b in enumerate(signs))
  assert p[low]==0
  return signs+[int(p[low^a]<p[low^b])for a,b in combinations((1,2,4),2)]
 adapt=list(zip(*(transcript(p) for p in group)))
 assert len(set(zip(*adapt)))==48 and finite('Adaptive',adapt)==6
 ids=[f'b{i}' for i in range(6)]
 h+=['read '+k+' = '+vec(c)for k,c in zip(ids,adapt)]
 checks('Adaptive',h,[(True,'covers('+vec(ids)+',rank)')]+[(False,'covers('+vec(c)+',rank)')for c in combinations(ids,5)])
 print(len(keep),'fixed classes, minimum 9, adaptive transcript 6')
 save('frames',dict(**reports,group=group,prices=prices,pairs=keep,basis=basis,
     collisions=[r['evidence']['collision'] for r in res[2:]],adaptive=adapt))
if __name__=='__main__':main()
