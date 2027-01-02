"""Ask native force on every input for the action of an edge distinction."""
from source import vec,checks,data,contacts,run
from functools import reduce
import itertools as it,json
V=range(8)
def save(tag,o):
 (data/(tag+'.json')).write_text(json.dumps(o,indent=1)+'\n')
def add(*terms):return reduce(lambda a,b:f'other({a},{b})',terms)
def term(x):return add(*(f'p{i}'for i in V if x>>i&1))if x else 'other(p0,p0)'
def head(g):
 return ['model Native { port '+vec(f'p{i}'for i in V)+' compare = '+vec(g)+' }','read nil = [0]','read zero = '+vec([0]*8),'case basis = '+vec(f'p{i}'for i in V)]
def equal(u,v):return f'force(zero,0,other(compare({u},basis),compare({v},basis)),0)'
def main():
 g=contacts()
 assert g==[22,41,73,134,97,146,148,104]
 edges=[(i,j)for i,j in it.combinations(V,2) if g[i]>>j&1]
 assert len(edges)==12
 readings={tuple((r&x).bit_count()%2 for r in g):x for x in range(256)}
 assert len(readings)==256
 h=head(g);tests=[];ask=[]
 for i in V:h.append(f'case one{i} = [p{i}]')
 for a,b in it.combinations(V,2):
  s=add(f'p{a}',f'p{b}')
  h.append(f'case sum{a}_{b} = [{s}]')
  tests += [(True,f'force(nil,0,compare({s},sum{a}_{b}),0)'),(True,equal(f'turn({s},{s})',s))]
  for i,j in [(a,b),(b,a)]:
   y=f'turn({s},p{i})'
   tests.append(((a,b)in edges,equal(y,f'p{j}')))
   tests.append(((a,b)not in edges,equal(y,f'p{i}')))
  if (a,b)in edges:
   for i,j in it.product(V,V):
    ask.append(f'force(nil,0,compare(turn({s},p{i}),one{j}),1)')
 ends=checks('Ends',h,tests)
 raw=run('AskTurns',h+['prove '+e for e in ask],2)
 bits=[int(q['satisfied'])for q in raw]
 assert len(bits)==12*64
 maps=[[readings[tuple(bits[t+i:t+i+8])]for i in range(0,64,8)]for t in range(0,len(bits),64)]
 checks('Edges',h,list(zip(bits,ask)))
 for (a,b),M in zip(edges,maps):
  for j in V:
   assert M[j]==(1<<j)^((((g[a]^g[b])>>j)&1)*((1<<a)|(1<<b)))
 # joint Boolean read across 28 pairs, with diagonal silence;
 # separate static permission from the optional call using duplicate copies.
 pairs=list(it.combinations(V,2))
 inp=[g[i]>>j&1 for i,j in pairs]*2
 swap=[int(ends[6*k+2]['verdict'].lower()=='proved') for k in range(len(pairs))]*2
 assert swap==inp
 issued=[0]*28+inp[28:]
 h=['model Cases { case 56 }','read contact = '+vec(inp),'read exchanges = '+vec(swap),'read issued = '+vec(issued)]
 checks('Issue',h,[(True,'derive([contact],exchanges)'),(False,'covers([contact,exchanges],issued)'),
  (False,'force(contact,1,issued,1)'),(False,'force(contact,1,issued,0)'),(True,'force(contact,0,issued,0)')])
 save('turns',dict(rows=g,edges=edges,maps=maps))
 print('Native pairs',len(pairs),'hot',len(edges),'decoded bits',len(bits))
if __name__=='__main__':main()
