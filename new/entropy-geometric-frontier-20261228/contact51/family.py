"""All installed replacement scripts and a coalesced output pool."""
import itertools,json,collections
from pathlib import Path
from fractions import Fraction as F
assert __debug__
d=json.load(open('../present50/boxes.json'));boot=json.load(open('../present50/boot.json'));r=boot['rules']
scripts=sorted({s for a in d for row in a[-1]for s in row[1:]})
def parse(word):
 st=[];nodes=[];dep=[];arg=[]
 for c in word:
  if c!='*':st.append((c.upper(),c));continue
  y,j=st.pop();x,i=st.pop();g=len(nodes)
  nodes.append(r[x+y][0]);dep.append({v for v in(i,j)if type(v)==int})
  arg.append((j,i)if r[x+y][1]else(i,j))
  st.append((nodes[-1],g))
 assert st==[('A',5)]
 return nodes,dep,arg
rows=[]
for word in sorted({s.upper()for s in scripts}):
 nodes,dep,_=parse(word);anc=[]
 for i,S in enumerate(dep):
  anc.append(S.union(*(anc[j]for j in S)))
  assert all(nodes[j]!=nodes[i] or j in anc[i] for j in range(i))
 orders=[];bad=[]
 def explore(done,live,peak):
  if len(done)==6:orders.append([peak,list(done)]);return
  movable=False
  for i in range(6):
   if i not in done and dep[i]<=live:
    new=(live-dep[i])|{i}
    assert len(set(nodes[j]for j in new))==len(new)
    movable|=len(new)<=2
    explore(done+[i],new,max(peak,len(new)))
  if not movable and peak<=2:bad.append(done)
 explore([],set(),0)
 rows.append(dict(word=word,colors=''.join(nodes),deps=[sorted(s)for s in dep],
  scripts=[s for s in scripts if s.upper()==word],orders=orders,stuck2=bad))
 print(word,len(orders),'peak',min(orders)[0],max(orders)[0],'stuck at two',len(bad))
assert (len(scripts),len(rows))==(83,6)
# Literal stationary values on the very same DAG
def k(x,y):
 a,b=([sum(z)-c for c in z]for z in(x,y))
 t=tuple(2*(a[i]*b[j]-a[j]*b[i])for i,j in ((1,2),(2,0),(0,1)))
 assert 0<sum(t)and sum(t)**2<=sum(v*v for v in t)-sum(t[i-1]*v for i,v in enumerate(t))<=1
 return t
G=[];groups=collections.defaultdict(list)
for ix,(_,m,h,l) in enumerate(json.load(open('return.json'))['walks'][6]['receipt']['cert']):
 for s in (h,l):
  V={a:tuple(F(j==(ord(a.upper())-65+ix)%3,2 if a.isupper()else 4)for j in range(3)) for a in 'ABCabc'}
  for i,(x,y) in enumerate(parse(s)[2]):
   V[i]=k(V[x],V[y])
   z=','.join(map(str,V[i]));groups[z].append(len(G));G.append(z)
  assert V[5]==V['A' if s==h else 'a']
assert sorted(map(len,groups.values()))==[2]*3+[3]*3+[7]*3
print('Stationary output classes',list(groups.values()))
Path('family.json').write_text(json.dumps(dict(rows=rows,fixed=G,classes=groups),separators=(',',':'))+'\n')
