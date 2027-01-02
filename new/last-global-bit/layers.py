"""Search all order-free anonymous layers, then ask the evaluator for their maps."""
from acquire import *
from itertools import permutations
def symmetry(D):
 g=[D['rows'][i] for i in E]
 return [[sum(1<<p[j]for j in range(8)if x>>j&1)for x in range(256)]
  for p in permutations(range(8))if all((g[i]>>j&1)==(g[p[i]]>>p[j]&1)for i,j in combinations(range(8),2))]
def action(L,x,B):
 states=[x];hits=[]
 for a in L:
  if B(a,x):
   x^=a;hits.append(a)
  states.append(x)
 return states,hits
def termword(L,v):
 return reduce(lambda x,a:f'turn(a{a},{x})',L,v)
def main():
 D,c,B=load();g=[D['rows'][a]for a in E];G=symmetry(D)
 O=sorted({tuple(sorted({f[x]for f in G}))for x in X})
 silent=lambda L:all(not B(x,y)for x,y in combinations(L,2))
 K=[A for A in O if silent(A)]
 assert (len(G),len(O),len(K))==(48,21,7)
 bank=range(256);maps={};layers=[]
 for n in range(len(K)+1):
  for J in combinations(K,n):
   L=sorted(sum(J,()))
   if not silent(L):continue
   table=[action(L,x,B)for x in bank]
   M=tuple(u[-1]for u,t in table)
   assert all(M[x]==action(L[::-1],x,B)[0][-1]for x in bank)
   if M not in maps:maps[M]=len(maps)
   layers.append(dict(actors=L,image=M[1],sizes=[len(t)for u,t in table]))
 assert len({m[1]for m in maps})==len(maps)
 target=next(u['image']for u in layers if u['actors']==[c])
 shortest=lambda goal: min((u for u in layers if c not in u['actors'] and u['actors'] and u['image']==goal),key=lambda u:len(u['actors']))
 six=shortest(target)['actors'];idle=shortest(1)['actors']
 print('orbits',len(O),'individually commuting orbits',len(K),'layers',len(layers),'maps',len(maps))
 for image in sorted(set(u['image']for u in layers)):
  print('image of port 1',image,'actor counts',[len(u['actors']) for u in layers if u['image']==image])
 print('shortest replacement',six,'shortest nonempty c-free identity',idle)
 assert len(six)==6 and len(idle)==8
 assert all(not D['charge'][a]for a in six) and all(D['charge'][a]for a in idle)
 assert all(all(sorted(f[a]for a in L)==L for f in G)for L in (six,idle))
 assert all(len(action(six,x,B)[1])==3 for x in bank if B(c,x))
 # Direct, complete, forward and reverse action, 8 separating probes at all 256 cases.
 h=head(g);ts=[]
 for i,L in enumerate([[],[c],six,six[::-1],idle,idle[::-1],six+[c]]):
  h.append(f'case w{i} = '+vec(termword(L,f'a{x}')for x in bank))
 h.append('read blank = '+vec([0]*256))
 for i,t in [(1,0),(2,1),(3,1),(4,0),(5,0),(6,0)]:
  for e in E:ts.append((i!=1,f'force(blank,0,other(compare(a{e},w{i}),compare(a{e},w{t})),0)'))
 checks('SameMap',h,ts)
 # Directly synthesize the edge-visible gate of each commuting actor.
 h=head(g)+['case bank = '+vec(f'a{x}' for x in bank)]
 ee=D['edges'];names=[f'd{i}'for i in range(len(ee))]
 h+=[f'read {name} = compare(produce(a{u},a{v}),bank)'for name,(u,v) in zip(names,ee)]
 ts=[]
 for a in six+[c]+idle+[1]:
  h+=[f'read t{a} = compare(a{a},bank)']
  use=next((J for n in range(1,8) for J in combinations(range(len(ee)),n) if reduce(int.__xor__,[ee[j][0]^ee[j][1]for j in J])==a),None)
  if use:
   ts.append((True,f'derive({vec(names[j]for j in use)},t{a})'))
  else:ts.append((False,f'covers({vec(names)},t{a})'))
 checks('Gates',h,ts)
 save('layers',dict(orbits=O,candidates=K,layers=layers,six=six,idle=idle,images={m[1]:m for m in maps}))
if __name__=='__main__':main()
