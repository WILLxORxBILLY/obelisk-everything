"""Compute the loss witnesses and the small-rank constants for the analytic bound."""
from layers import *
def main():
 D,c,B=load();G=symmetry(D);r=D['rows'];g=[r[e]for e in E]
 frozen=json.loads((data/'native.json').read_text())['frozen']
 # Raw minimum loss against forced fixed inputs for each actor different from c.
 hist=Counter()
 for x in X:
  if x in frozen:continue
  for a in X:
   if a!=c and B(a,x):
    hits=sum(B(x,y) and B(a,y)for y in frozen)
    hist[hits]+=1
 assert min(hist)==16
 print('loss against stationary cases',dict(sorted(hist.items())))
 # Loss bound after choosing nearer reference among the two classified maps.
 table=[]
 for k in range(0,32,8):
  for q in range(0,65,8):
   l=k+q
   if l<=8:continue
   bound=max(l*(65-l),16*k+max(0,q*(128-q)*7//16-q*k))
   table.append([k,q,bound])
 assert min(t[-1]for t in table)>488
 print('lower bound on large deviations',min(t[-1]for t in table))
 # Spectrum check by the exact centred matrix square on the odd masks.
 odd=[x for x in X if B(x,c)]
 for x in odd:
  for y in odd:
   assert sum((-1)**(B(x,z)^B(z,y))for z in odd)==128*((x==y)-(x^c==y))
 maps={}
 for key,F in [('Other',[r[x] if x in E else x for x in range(256)]),
               ('Partial',[x^c if x in E else x for x in range(256)])]:
  assert all(x==F[x]or B(x,F[x])for x in X)
  assert all(F[f[x]]==f[F[x]]for f in G for x in X)
  loss=[[x,y] for x,y in combinations(X,2)if B(x,y)and not B(F[x],F[y])]
  assert len(loss)==488
  gains=sum(not B(x,y) and B(F[x],F[y])for x,y in combinations(X,2))
  print(key,'loss',len(loss),'gains',gains,'actors',sorted({x^F[x]for x in E}))
  maps[key]=dict(response=F,loss=loss,gains=gains)
  h=head(g)+['case bank = '+vec(f'turn(a{x^F[x]},a{x})'for x in X),
      'read blank = '+vec([0]*255)]
  ts=[]
  for x in X:
   h+=[f'read want{x} = '+vec(B(F[x],F[y])for y in X)]
   ts.append((True,f'force(blank,0,other(compare(turn(a{x^F[x]},a{x}),bank),want{x}),0)'))
  for e in E:
   ts.extend([(True,eq(f'turn(a{e^F[e]},a{e})',f'a{F[e]}')),
     (False,eq(f'turn(a{e^F[e]},a{e})',f'a{e}'))])
  checks('Loss'+key,h,ts)
 save('margin',dict(frozenHist=hist,table=table,maps=maps))
if __name__=='__main__':main()
