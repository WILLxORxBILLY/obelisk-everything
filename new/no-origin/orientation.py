from past import *
def main():
 T=load()[8];D=graph(T);C=cube(T);B,=D[C]
 V,=[x for x in components(D)if C in x]
 # No caller-designated start. Test all source choices under the same price.
 sizes=Counter()
 for r in V:
  q=[r];seen={r}
  for u in q:
   for v in D[u]:
    if v not in seen:seen.add(v);q.append(v)
  ix={x:i for i,x in enumerate(q)}
  assert len(q)==len(V) and not any(ix[v]<0 for v in D[r])
  assert all(any(ix[v]<ix[u]for v in D[u])for u in q[1:])
  sizes[len(seen)]+=1
 save('orientation',dict(choices=len(V),sizes=sizes,cost=sum(len(D[i])for i in V)//2))
 # Every cube contact can be blocked or allowed by changing the order.
 # Enumerate possible directions on one edge. Static permission is unchanged.
 lines=['model Orient { case 4 }','read permission = [1,1,1,1]',
       'read out = [0,1,0,1]','read back = [0,0,1,1]',
       'read bothways = change(out,back)','read viable = [0,1,1,0]']
 checks('Orient',lines,[(True,'derive([out,back],viable)'),(False,'covers([permission,viable],out)'),
   (False,'force(viable,1,out,1)'),(False,'force(viable,1,out,0)'),(True,'force(viable,1,bothways,0)')])
 print('optimal one-step orientations exhibit',len(V),'different unique-source choices')
if __name__=='__main__':main()
