"""Recover the neighbour response as a single individually posed native exchange."""
from choice import *
def prod(a,b):return f'produce({a},{b})'
def matrix(xs):return [sum(B(x,y)<<j for j,y in enumerate(xs)) for x in xs]
def main():
 h=head(G);tests=[];ledger=[];v=[];u=[]
 for i,x in enumerate(E):
  H=[p for p in group if p[x]==x]
  fixed=[a for a in A if B(x,a)and all(p[a]==a for p in H)]
  assert sorted(fixed)==sorted([G[i],G[i]^x])
  links=[j for j,y in enumerate(E) if B(x,y)]
  assert len(links)==3 and not any(B(E[a],E[b])for a,b in combinations(links,2))
  for k,order in enumerate(permutations(links)):
   actor=reduce(lambda t,j:prod(t,f'p{j}'),order,f'p{i}')
   name=f's{i}_{k}'
   h.append(f'{name} = {actor}')
   # No composed update. Compare two individually posed native answers.
   a=f'turn({name},p{i})'
   b=f'turn(produce({name},p{i}),p{i})'
   tests.extend([(True,eq(name,term(x^G[i]))),(True,eq(a,term(G[i]))),(True,eq(b,name)),
                 (True,eq(prod(name,f'p{i}'),a))])
   if not k:v.append(a);u.append(b)
  ledger.append(dict(target=x,neighbors=links,stabilizer=len(H),fixed_hot=fixed,unrestricted=[a for a in X if B(x,a) and all(p[a]==a for p in H)]))
 h+=['case forward = '+vec(v),'case alternate = '+vec(u)]
 for i in I:
  h.append(f'read r{i} = '+vec(G[i]>>j&1 for j in I))
  tests.extend([(True,f'force(zero,0,other(compare({v[i]},forward),r{i}),0)'),
                (True,f'force(zero,0,compare({u[i]},alternate),0)')])
 checks('Single',h,tests)
 # All 8 value-level assignments when arbitrary other is permitted.
 det=[]
 for k in range(16):
  cols=[sum(1<<j for j in I if k>>(i^j).bit_count()&1)for i in I]
  if not B(cols[0],1):continue
  answers=[x^a for x,a in zip(E,cols)]
  det.append(dict(shell=k,actor=cols[0],produced=cols[0]in A,output=answers[0],positive=any(matrix(answers)),literal=matrix(answers)==G))
 assert len(det)==8 and sum(d['positive']for d in det)==4
 assert [d['actor'] for d in det if d['produced'] and d['positive']]==[23]
 # Single-actor data flow search, allowing arbitrary sharing of earlier results.
 known={tuple(sorted(E))};first={a:0 for a in E};counts=[]
 for k in range(1,5):
  new=set()
  for bank in known:
   for a,b in combinations(bank,2):
    if B(a,b) and (a^b) not in bank:
     first.setdefault(a^b,k);new.add(tuple(sorted((*bank,a^b))))
  counts.append(len(new));known=new
 assert all(first[x^G[i]]==3 and first[G[i]]==4 for i,x in enumerate(E))
 # Check commutation of the two productions at every input for each neighbour pair.
 for i in I:
  for a,b in combinations([y for y in E if B(E[i],y)],2):
   action=lambda x,y:x^y if B(x,y)else 0
   assert all(action(action(x,a),b)==action(action(x,b),a)for x in range(256))
 # Native force and covers on static optional criterion, with both deletions.
 lines=['model Alternatives { case 8 }']+['read '+k+' = '+vec(int(v[k]) for v in det) for k in ['produced','positive','output']]
 lines+=['read chosen = '+vec(int(v['output']==22) for v in det),'read both = change(produced,positive)']
 checks('Alternatives',lines,[(True,'force(both,1,chosen,1)'),(False,'force(positive,1,chosen,1)'),
   (False,'force(produced,1,chosen,1)'),(False,'covers([produced,positive],output)')])
 save('single',dict(port=ledger,unrestricted=det,banks=counts))
 print('All 48 nested expressions, 2 produced hot choices per port, 1 retains positivity, shared banks',counts)
if __name__=='__main__':main()
