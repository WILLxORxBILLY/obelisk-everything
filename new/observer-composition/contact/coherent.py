"""Exact coherent lift on the declared 44 histories, integer numerators throughout."""
from many import possibilities,letters,group,actors
from pre import *
K=[h^z for h in H[:4]]
D=[x for x in g.all if all(not B(x,k)for k in K)]
def inv(w):
 return tuple(sum(x==i and y==j for t,x in enumerate(w)for y in w[t+1:])%2 for i,j in itertools.combinations(range(4),2))
def rank(S):
 d={0}
 for s in S:d|={i^s for i in d}
 return len(d).bit_length()-1
def shift(w,base):
 y={128:1};true=y;data=[]
 x=128
 for a in w:
  h=H[a];b=B(h,x);k=h^z
  X=list(y)[0];assert X==my(x)
  assert B(k,X)==b and b==(a!=4)
  if b:
   U=base[a]
   t=mul(mul(U,y),adj(U));assert all(abs(c)==2 for c in t.values())
   y={k:v//2 for k,v in t.items()}
   true=mul(true,{h:1})
  data.append([a,x,X,b,next(iter(y)),int(next(iter(y.values()))<0)])
  x=T(h,x)
  assert y==mul(true,{z*p[x]:1})
 return data
def result():
 assert len(words)==44 and len(orig)==30 and len(O)==15
 assert add(K)==H[4] and len(D)==16 and rank(K)==rank(D)==4
 assert sum(not q(x)for x in D)==6
 assert all(B(d,H[4])==0 for d in D)
 assert all(q(x)==f(x,x)for x in g.all)
 assert all(B(x,y)==f(x,y)^f(y,x)for x in g.all for y in g.all)
 for i in range(4):
  assert rank({my(x)for x,j in orig if i==j})==4
  assert sorted(100^d^K[i]*B(d,128)for d in D)==possibilities(i)
  for d in D:
   s=100^d^K[i]*B(d,128)
   assert q(s)==q(d) and B(s,K[i])
   L=actors([s]*4)[i]
   assert mul(L,L)=={0:2*(-1)**q(d)}
   for v in g.all:
    expected={v:(-1)**B(v,s)}
    if B(K[i],v):expected=mul(expected,mul({H[i]:1},{z:1}))
    assert mul(mul(L,{v:1}),adj(L))=={t:2*c for t,c in expected.items()}
 for x,a in orig:
  assert B(x,H[4])==p[x] and (a!=4 or p[x]==0)
 failures=[]
 for i,h in enumerate(H):
  few=next(xs for n in range(1,6) for xs in itertools.combinations([x for x in O if not B(x,h)],n) if add(map(my,xs))==h^z)
  assert len(few)==4
  failures.append(few)
  assert not any(all(B(t,my(x))==p[x]*B(x,h) for x in O)for t in g.all)
 assert all(B(134,my(x))==p[x]for x in O)
 trace={};sigs={};d=group(gate());classes=[];labels=[]
 for w,s in words.items():
  name=letters(w);trace[name]=rs=shift(w,gate())
  assert rs[-1][-1]==s
  a=d[w];gmat=[]
  for t in g.E:
   u=t
   for i in w:
    if i!=4:u=T(K[i],u)
   gmat.append(u)
   assert abs(mul(mul(a,{t:1}),adj(a))[u])==256
  if gmat not in classes:classes.append(gmat)
  if norm(a)not in labels:labels.append(norm(a))
  sigs[name]=dict(grade=classes.index(gmat),literal=labels.index(norm(a)),sign=s,inv=inv(w),terms=norm(a))
  assert mul(adj(a),a)=={0:256}
 assert len(classes)==6 and len(labels)==9
 comps=[];hist=Counter()
 for w,v in itertools.combinations(words,2):
  m,n=map(letters,[w,v])
  if sigs[m]['grade']!=sigs[n]['grade']:
   assert proj(d[w])!=proj(d[v]);c=[0,0]
  else:
   assert proj(d[w])==proj(d[v])
   e=1 if d[w]==d[v]else -1
   mask=tuple(a^b for a,b in zip(inv(w),inv(v)))
   assert mask in [(0,)*6,(1,0,1,1,0,1)]
   c=[e,e*(-1 if mask[0]else 1)]
  comps.append([m,n,*c]);hist[tuple(c)]+=1
 assert hist==Counter({(0,0):632,(1,1):288,(-1,-1):20,(1,-1):4,(-1,1):2})
 sizes={}
 for name,L in [('all',D),('J',[x for x in D if not B(x,z)]),('unit',[x for x in D if not q(x)]),('both',[x for x in D if not q(x)and not B(x,z)])]:
  sizes[name]=sorted(Counter(B(a^c,b^d)for a,b,c,d in itertools.product(L,repeat=4)).items())
 shortest=[]
 for l in range(10):
  P={w[:l]for w in words}
  short=[(letters(w),letters(v)) for w,v in itertools.combinations(sorted(P),2)if sorted(w)==sorted(v) and norm(d[w])==norm({x:-c for x,c in d[v].items()})]
  shortest.append(short)
 assert list(map(len,shortest))==[0]*8+[2,22]
 print('44 histories •',len(d),'prefixes • 6 full actions, 9 canonical literal words •',hist)
 print('Gamma fibres',sizes,'• first opposite issued prefixes',shortest[8])
 return dict(trace=trace,sigs=sigs,comps=comps,fail=failures,short=shortest,counts=sizes,classes=classes,spectators=D,
             basis=[5,58,82,138],options=[possibilities(i)for i in range(4)])
if __name__=='__main__':
 Path('gate.json').write_text(json.dumps(result(),separators=(',',':'))+'\n')
