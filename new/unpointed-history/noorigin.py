"""Test the interfaces used in Lean, and recover origins from unpointed supports."""
from acquire import *
from itertools import product
def audit(n):
 # For each total deterministic map, generate pointed rays from every state.
 # Group rays by their unpointed length-two support. Independent of the map outside it.
 V=range(n);fibres={}
 for F in product(V,repeat=n):
  for s in V:
   seen=set();q=s
   while q not in seen:seen.add(q);q=F[q]
   k=tuple(sorted((x,F[x])for x in seen))
   fibres.setdefault(k,set()).add(s)
 counts=Counter()
 for k,starts in fibres.items():
  dom=set(dict(k));missing=dom-set(dict(k).values())
  if missing:
   assert starts==missing and len(starts)==1
   counts['transient']+=1
  else:
   assert starts==dom
   counts['cycle']+=1
 return dict(counts)
def main():
 D,c,B=load();V=range(256);O=[x for x in X if B(x,c)]
 r=D['rows'];assert len(set(r))==256
 for x in V:
  assert B(x,x)==0 and r[x^c]==r[x]^255 and B(x,x^c)==B(x,c)
  for i,j in product(E,repeat=2):assert B(x,i^j)==B(x,i)^B(x,j)
  for y in V:assert B(x,y)==B(y,x)
 for x,y in product(O,repeat=2):
  if B(x,y):assert not B(x^c,y)
  elif x!=y:assert any(B(x,z) and B(z,y)for z in O)
 h=head([r[e]for e in E])
 ts=[]
 for x in O:
  ts.extend([(True,eq(f'turn(a{c},turn(a{c},a{x}))',f'a{x}')),
             (False,eq(f'turn(a{c},a{x})',f'a{x}'))])
 # Recover all possible effective actors on a port from Rust judgments.
 qs=[eq(f'turn(a{a},p0)','p0')for a in V]
 replies=run('AskFirst',h+['prove '+q for q in qs],2)
 hot=[a for a,j in enumerate(replies)if not j['satisfied']]
 assert len(hot)==128 and c in hot and min(hot)==2 and 3 in hot
 ts.extend((a not in hot,q)for a,q in enumerate(qs))
 checks('Origin',h,ts)
 u=json.loads((data/'hidden.json').read_text())
 out={}
 for key,v in u.items():
  if key=='odd':continue
  counts=Counter()
  for cycle in v['cycles']:
   edges=[(x,t,x^y,y,w)for (x,t),(y,w)in zip(cycle,cycle[1:]+cycle[:1])]
   assert all(B(e[0],e[3]) for e in edges)
   assert {e[:2]for e in edges}=={e[3:]for e in edges}
   for size in (1,2,3,4,9,32):
    def blocks(i):
     return Counter(tuple(edges[(j+i+k)%len(edges)]for k in range(size))for j in range(len(edges)))
    assert all(blocks(i)==blocks(0)for i in range(len(edges)))
   counts['cycles']+=1
   counts['mixed']+=int(0<sum(e[2]==c for e in edges)<len(edges))
  out[key]=dict(counts)
 mixed=next(z for z in u['plain1']['cycles']if len(z)==3)
 a=[x^y for (x,t),(y,w)in zip(mixed,mixed[1:]+mixed[:1])]
 assert a==[22,233,255]
 # Cases are three rays and one full line with identical unpointed language.
 # The target coding is supplied by the mathematical example, not inferred as history.
 suite=['model Cut { case 4 }','read support = [0,0,0,0]',
        'read starts = [1,1,1,0]','read leadsC = [0,0,1,0]',
        'read origin = [1,23,254,0]']
 checks('Cut',suite,[(False,'covers([support],starts)'),(False,'covers([support,starts],leadsC)'),
   (False,'force(starts,1,leadsC,1)'),(False,'force(starts,1,leadsC,0)'),
   (True,'covers([origin],leadsC)')])
 print('hot choices',len(hot),'rotation actors',a,'cycles',out)
 counts={n:audit(n)for n in range(1,7)}
 print('unpointed supports',counts)
 save('origins',dict(actors=hot,mixed=mixed,labels=a,controllers=out,supports=counts))
if __name__=='__main__':main()
