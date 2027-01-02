"""Independent construction on labels. Delay the fixed point until the end."""
from cube import *
def main():
 D=json.loads((data/'cube.json').read_text())
 r=D['rows'];g=[r[e]for e in E];G=sym(g)
 c=json.loads((data/'hinge.json').read_text())['c']
 B=lambda a,b:(r[a]&b).bit_count()%2
 O=D['Full']['orbits'];pair=next(C for C in O if len(C)==2)
 types=[C for C in O if C[0].bit_count()%2 and len(C)==8]
 assert len(types)==4 and all(len(C)>=8 for C in O if C[0].bit_count()%2)
 def build(start,K,late):
  known=set(start);layers=[sorted(start)];graph={}
  while len(known)<len(X):
   new={}
   for z in X:
    if z in known or (z==c and late and len(known)<254)or z in new:continue
    H=[f for f in G if f[z]==z]
    for a in sorted(known):
     b=a^z
     if b not in known or not B(a,b):continue
     P={(f[a],f[b])for f in H}
     if len(P)>K:continue
     for f in G:
      Q=sorted({(f[u],f[v]) for u,v in P})
      assert new.setdefault(f[z],Q)==Q
     break
   assert new
   known.update(new);graph.update(new);layers.append(sorted(new))
  for z,L in graph.items():
   assert 0<len(L)<=K and all(B(a,b) and a^b==z for a,b in L)
   for f in G:assert sorted((f[a],f[b])for a,b in L)==graph[f[z]]
  return dict(layers=layers,graph=graph)
 ans={}
 for mode,K,late in [('Root',4,False),('Last',8,True)]:
  for C in types:
   plan=build(C+(pair if late else [c]),K,late)
   if C!=E:continue
   if late:assert plan['layers'][-1]==[c] and len(plan['graph'][c])==8
   h=head(g);ts=[]
   for z,P in plan['graph'].items():
    for a,b in P:
     ts.extend([(True,eq(f'produce(a{a},a{b})',f'a{z}')),
                (True,eq(f'turn(a{a},a{b})',f'a{z}')),(False,eq(f'turn(a{a},a{b})',f'a{b}'))])
   checks(mode,h,ts);ans[mode]=plan
   print(mode,[len(l)for l in plan['layers']],len(ts)//3,'ordered explanations')
 # Primitive observations are the same between these alternatives.
 checks('Chronology',['model Histories { case 2 }','read cube = [0,0]','read source = [1,0]'],
        [(False,'covers([cube],source)'),(False,'force(cube,0,source,1)'),(False,'force(cube,0,source,0)')])
 save('last',ans)
if __name__=='__main__':main()
