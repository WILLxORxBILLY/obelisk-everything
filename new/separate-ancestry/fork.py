"""Search for opposite single-branch outcomes from one native split, with equal shapes."""
from audit import *
R=json.loads((data/'audit.json').read_text())['rows']
G=[R[e]for e in E]
def B(a,b):return (R[a]&b).bit_count()%2
def edges(p):
 return [(t,a,b)for t,(a,b)in p.items()]+[(t,b,a)for t,(a,b)in p.items()]
def blockers(p,t,a):
 L=cone(p,a)
 return [d for d in X if B(t,d)and not any(B(z,d)for z in L)]
def used(p):return set(p)|{a for _,a,_ in edges(p)}
def fresh(p,t):
 seen=used(p)
 for a in X:
  b=t^a
  if a not in seen and b not in seen and B(a,b):yield a,b
def hidden():
 p={3:[1,2]}
 # Native movement rows define the trial products. Check every branch after each extension.
 order=[1,2]
 for j in range(6):
  t=order[j]
  for a,b in fresh(p,t):
   c={**p,t:[a,b]}
   if all(blockers(c,u,v) for u,v,w in edges(c)):
    p=c;order.extend([a,b]);break
  else:raise AssertionError('no blind extension')
 return p
def plant(p,t,x):
 for a,b in fresh(p,t):
  w={**p,t:[a,b]}
  for u,v in fresh(w,a):
   r=u^x
   if B(u,r) and (r,b^r) in fresh({**w,a:[u,v]},b):
    return {**w,a:[u,v],b:[r,b^r]}
 raise AssertionError('no hot shortcut')
def leaky():
 p={3:[1,2]}
 for t in (1,2):p=plant(p,t,3)
 return p
def probe(p,tag):
 h=setup(G);tests=[];qs=[];summary=[]
 for t,(a,b)in p.items():
  tests.extend([(True,eq(f'produce(a{a},a{b})',f'a{t}')),(True,f'derive([q{a},q{b}],q{t})')])
 for t,a,b in edges(p):
  bank=cone(p,a)
  qs.append(f'covers({vec("q"+str(x)for x in bank)},q{t})')
 raw=run('Ask'+tag,h+['prove '+q for q in qs],2)
 for (t,a,b),q,j in zip(edges(p),qs,raw):
  bank=cone(p,a)
  ok=j['satisfied']
  W=blockers(p,t,a)
  assert bool(W)!=ok
  item=dict(output=t,side=a,bank=bank)
  tests.append((ok,q))
  if ok:
   u,v=next((u,v)for u,v in combinations(bank,2)if B(u,v)and u^v==t)
   tests.extend([(True,eq(f'produce(a{u},a{v})',f'a{t}')),(True,f'derive([q{u},q{v}],q{t})')])
   item['shortcut']=[u,v]
  else:
   i,k=j['evidence']['collision']
   d=i^k
   assert d in W
   item['flip']=d
   h+=[f'case f{a} = [a{d}]']
   tests.extend((True,f'force(nil,0,compare(a{v},f{a}),0)')for v in bank)
   tests.append((True,f'force(nil,0,compare(a{t},f{a}),1)'))
   # In every possible fibre each case is paired with its translate.
   assert all(B(t,x)!=B(t,x^d)and all(B(v,x)==B(v,x^d)for v in bank)for x in range(256))
  summary.append(item)
 checks(tag,h,tests)
 print(tag,'products',p,'shortcuts',[(m['output'],m['side'],m['shortcut'])for m in summary if 'shortcut'in m])
 return dict(parents=p,rows=summary)
def main():
 h=probe(hidden(),'Hidden')
 l=probe(leaky(),'Leaky')
 assert all('flip'in m for m in h['rows'])
 assert all('shortcut'in m for m in l['rows']if m['output']==3)
 save('fork',dict(Hidden=h,Leaky=l))
if __name__=='__main__':main()
