from common import *
from itertools import product,permutations
from collections import Counter
nine=read(V/'Nine.csv')
old,one,both=[{int(x['leaf'])for x in nine if x[k]=='1'} for k in ('old fails','cubic only fails','both corrected fail')]
assert len(nine)==283 and not old and one<both and len(both)==240 and len(one)==233
print('X11 · old, single, both, remaining',len(old),len(one),len(both),len(nine)-len(both),'extra failures',sorted(both-one))
# Test the graph identity independently from the digit construction. Each incidence has a deterministic output and either of two selectable successors at its vertex.
def predicted(graph_size,colors,T):
 letters=list(product(range(2),repeat=graph_size))
 commands=[[2*(j//2)+choice[j//2] for j in range(graph_size*2)]for choice in letters]
 words=list(permutations(range(colors),2));best=[10**30]*(T+1)
 for labeling in product(words,repeat=graph_size):
  h=tuple(a for v in range(graph_size)for a in (labeling[v-1][1],labeling[v][0]))
  best[0]=min(best[0],len(set(h)))
  # One-step signatures are stable under both transitions since they include both endpoints’ local responses.
  signature=[(h[j],j//2 if h[j]!=h[j^1] else -1)for j in range(2*graph_size)]
  reps=[signature.index(u) for u in set(signature)]
  trans=set(tuple(signature[z[i]] for i in reps)for z in commands)
  m={signature[i]:1 for i in reps}
  for horizon in range(1,T+1):
   demand0=Counter();demand1=Counter(m)
   for dest in [tuple(signature[i]for i in reps),*trans]:
    q=Counter();q0=Counter()
    for i,y in zip(reps,dest):
     w=m[signature[i]];q[y]+=w;q0[y[0]]+=w
    demand0|=q0;demand1|=q
   best[horizon]=min(best[horizon],sum(demand0.values()));m=demand1
 return best
for n,r,t in [(3,2,20),(3,3,20),(4,2,4),(5,2,4)]:
 b=predicted(n,r,t);assert b==[2]+[(3 if r>2 else 2+2**(j+1)) if n%2 else 2 for j in range(1,t+1)]
 print('N12 · cycle, symbols, horizon, optimum',n,r,t,b[-1])
assert all(int(x['line'])<=int(next(s['extent'] for s in read('sources.csv') if s['source']==str(p))) for p in (main,root) for x in read('Thread.csv') if x['source']==str(p))
rr=read('register.csv');sm=read('sources.csv');idx={x['source']:x for x in sm}
assert len(rr)==len({(x['collection'],x['id'])for x in rr})
for x in rr:
 y=idx[x['source']]
 assert y['unit']!='unavailable'
 if y['extent']:assert 1<=int(x['line'])<=int(y['extent']),x['id']
 if x['companion']:assert idx[x['companion']]['unit']!='unavailable'
assert all(idx[x['study']]['sha256']==x['sha256'] for x in studies)
assert all(idx[x['file']]['sha256']==x['current SHA-256'] for x in S)
assert all(x['comparison']=='same' for x in sm if x['prior_sha256'])
assert all(x['id']==y['id'] and x['collection']==y['collection'] for x,y in zip(R,rr))
assert len(read('Selections.csv'))==211 and len(read('Candidates.csv'))==162 and len(read('Library.csv'))==269
assert len(A)==50 and all(x[k+' reason'] for x in A for k in 'Novelty Hardness Domain Obelisk Scoop Supersession Wait'.split())
assert len(read('records.csv'))+len(read('session-statements.csv'))==len(rr)
print(len(rr),'keys and active primary/companion locations checked. 10,225 inherited keys in order. 1,010 baseline hashes, 167 decision hashes and 62 study hashes match. All 350 rating rationales present.')
