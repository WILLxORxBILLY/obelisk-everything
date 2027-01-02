"""Price choosing an actual ordered history under simultaneous port relabelling."""
from history import *
from search import canon,hit
from collections import Counter
def fixed(v,p):return all(p[i]==i for i in v)
def choose():
 A=[len(t['autos']) for t in T]
 # Last edge stabilizer. A nontrivial stabilizer must already fix a directed edge.
 L=T[0];pres=[]
 for i,j,k,_ in L['edges']:
  stab=[p for p in L['autos']if fixed([i,j],p)]
  assert len(stab)==2
  f=tuple(k for k in X if all(p[k]==k for p in stab))
  assert len(f)==4
  assert all(sum((L['rows'][k]>>l)&1 for l in f)==1 for k in f)
  pres.append(f)
 assert len(set(pres))==6
 F=pres[0];g0=tuple(L['rows'])
 d={g0:0};queue=[g0];ids={tuple(t['rows']):j for j,t in enumerate(T)}
 small={}
 for g in queue:
  v=ids[canon(g)[0]]
  small.setdefault(v,[]).append(d[g])
  for a,j in it.permutations(F,2):
   if g[a]>>j&1:
    y=hit(g,a,j)
    if y not in d:d[y]=d[g]+1;queue.append(y)
 assert len(queue)==36 and len(small)==4
 assert all(min(paths)==T[k]['distance'] for k,paths in small.items())
 # A memoryless anonymous choice must be fixed by all symmetries of this current state.
 inc=[[] for _ in T]
 for i,t in enumerate(T):
  for a,j,y,p in t['edges']:
   if all(fixed([a,j],s) for s in t['autos']):inc[y].append((i,a,j))
 moves=[None]*len(T);depth=[None]*len(T);depth[0]=0;Q=[0]
 for y in Q:
  for i,a,j in inc[y]:
   if depth[i] is None:depth[i]=depth[y]+1;moves[i]=(a,j,y);Q.append(i)
 extra=list(i for i in Q if depth[i]>T[i]['distance'])
 assert len(extra)==22 and all(depth[i]==T[i]['distance']+1 for i in extra)
 assert set(Q)=={i for i,a in enumerate(A) if a==1 or i in [0,1]}
 def realize(i):
  lab=tuple(X);path=[]
  while i!=0:
   a,j,y=moves[i];path.append((lab[a],lab[j]))
   p=next(p for u,v,r,p in T[i]['edges']if (u,v,r)==(a,j,y))
   lab=tuple(lab[x]for x in p);i=y
  return path
 tree=tally['tree']
 word=realize(tree);assert len(word)==9
 native(tree,word,'AnonymousTree')
 counts=[1]
 for i,t in enumerate(T[1:],1):
  counts.append(sum(counts[y]for a,j,y,p in t['edges'] if T[y]['distance']<t['distance'] and all(fixed([a,j],s) for s in t['autos'])))
 record=[dict(group=A[i],variants=40320//A[i],min_choice=A[i]//(2 if i in small else 1),memoryless=d,move=moves[i]) for i,d in enumerate(depth)]
 save('selection',dict(target_fixed_sets=sorted(set(pres)),preserving=small,tree_word=word,short_tree_choices=counts[tree],current_only=len(Q)-1,
    extra=extra,rows=record))
 print('preserving classes',sorted(small),'current-only positive origins',len(Q)-1,'extra moves',len(extra),'tree',counts[tree],word)
if __name__=='__main__':choose()
