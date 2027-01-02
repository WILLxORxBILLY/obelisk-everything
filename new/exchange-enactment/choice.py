"""Separate exposure, canonical actor value, and canonical native term."""
from exposure import *
from collections import Counter
def action(p):
 return tuple(sum(1<<p[i] for i in I if x>>i&1)for x in range(256))
perms=[p for p in permutations(I) if all((G[i]>>j&1)==(G[p[i]]>>p[j]&1)for i,j in combinations(I,2))]
group=[action(p)for p in perms]
C3=[p for p in group if p[1]==1 and all(p[p[p[i]]]==i for i in E)]
assert len(group)==48 and len(C3)==3
def B(x,y):return cross(G,x,y)
menu={str(d):[a for a,(k,*_)in A.items() if k<=d]for d in [1,2,3]}
menu.update(all=list(X),anchors=E)
def orbit_price(x,bank,H):
 return min((len({p[a]for p in H})for a in bank if B(x,a)),default=0)
def stats(group):
 records=[]
 for x in X:
  H=[p for p in group if p[x]==x]
  costs={k:orbit_price(x,s,H) for k,s in menu.items()}
  assert costs['3']==costs['all']
  records.append(dict(x=x,H=len(H),price=costs))
 totals={k:dict(sorted(Counter(r['price'][k]for r in records).items()))for k in menu}
 return dict(totals=totals,records=records)
def orbit_selection(group,bank):
 f={}
 for x in X:
  if x in f:continue
  H=[p for p in group if p[x]==x]
  a=next((a for a in bank if B(x,a) and all(p[a]==a for p in H)),None)
  if a is not None:
   for p in group:f[p[x]]=p[a]
 assert all(p[f[x]]==f[p[x]] for x in f for p in group)
 return f
def test_map(f,tag):
 h=head(G)+names_of_actors();tests=[]
 for x,a in sorted(f.items()):
  h.append(f'case t{x} = [{term(x)}]')
  tests.append((True,f'force(nil,0,compare(a{a},t{x}),1)'))
  tests.append((True,eq(f'turn(a{a},{term(x)})',term(x^a))))
 checks(tag,h,tests)
def main():
 S=stats(group);T=stats(C3)
 print('Unmarked',S['totals']);print('Residual C3',T['totals'])
 assert all(len({p[x]for p in group})==1 for x in [0,255])
 assert all(not any(B(x,a)and p[a]==a for a in X)
            for p in group if p!=group[0] and all(p[p[i]]==i for i in E)
            for x in [next(i^p[i] for i in E if p[i]!=i)])
 f=orbit_selection(group,menu['3']);r=orbit_selection(C3,menu['3'])
 assert len(f)==160 and len(r)==255
 test_map(f,'Anonymous');test_map(r,'Hint')
 # What part of a canonically selected value can be named by a single
 # invariant syntax tree? A hot anchor must occur in a hot tree.
 gap=[d['x']for d in S['records'] if d['price']['3']==1 and d['price']['anchors']!=1]
 assert len(gap)==8
 print('Gap',gap,[(x,f[x]) for x in gap])
 # Acquire by the read bits alone the predicates under study.
 keys=['exposed','uniqueValue','uniquePlan']
 h=['model Choice { case 256 }']
 terms=[[B(x,a)for x in range(256)]for a in E]
 labels=[f'r{i}'for i in I];h+=['read '+l+' = '+vec(t)for l,t in zip(labels,terms)]
 targets=[[0]+[int(d['price'][k]==1)for d in S['records']]for k in ['3','anchors']]
 targets=[[0]+[1]*255]+targets
 h+=['read '+k+' = '+vec(t)for k,t in zip(keys,targets)]
 tests=[(True,f'derive({vec(labels)},{k})')for k in keys]
 tests+=[(False,'covers([exposed],uniqueValue)'),(False,'covers([exposed,uniqueValue],uniquePlan)')]
 checks('Price',h,tests)
 save('choice',dict(unmarked=S,C3=T,group=perms,anonymous=f,marked=r,gap=gap))
if __name__=='__main__':main()
