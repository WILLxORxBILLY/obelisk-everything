"""Independent audit. No imports from the synthesizer."""
import json, itertools as I
from pathlib import Path
from collections import Counter
assert __debug__
D=Path('data')
def read(name):return json.loads((D/(name+'.json')).read_bytes())
R,A,C,E=map(read,['paths','adaptive','charge','event'])
def dot(a,b):return (a&b).bit_count()%2
G=json.load(open('../observable-act/Atlas/src/contract.json'))['form']
assert R['form']==G
V=range(256)
def charge(x):
 return (x.bit_count()+sum(dot(mask,x%(1<<i)) for i,mask in enumerate(G) if x>>i&1))%2
q=list(map(charge,V)); assert q==R['charge']
def hit(x,y):return q[x]^q[y]^q[x^y]
t=6
menu=[x for x in V if q[x]]+[6]
def probes(rows,z):
 return sum((hit(l>>8,z[0])^hit(l&255,z[1]))<<i for i,l in enumerate(rows))
def code(z):
 return probes(C['rows'],z)^(C['chargeMask']*q[z[0]])
paths={k:R[k]for k in ['fast','source','resume','twin']}
paths['adaptive']=A['paths']
lookup={tuple(z):(v,x,j,delta) for z,v,x,j,delta in C['cuts']}
assert len(lookup)==len(set(val[0] for val in lookup.values()))==1255
assert len(C['event'])==243
for k,v in C['event'].items():
 for i in (0,1):
  if v[i]:
   assert v[1-i]==0 and v[i] in menu
   for x in V:
    if hit(v[i],x):
     l=[177,42];l[i]=x;old=code(l)
     l[i]^=v[i]
     assert code(l)^old==int(k)
assert len(set(map(tuple,C['event'].values())))==243
panels={name:E[name]for name in ['source','resume']}
for name,p in paths.items():
 seen={};states=set();L=Counter()
 for source,r in p.items():
  x=int(source)
  assert r[0]==[x,6] and r[-1]==[6,x]
  L[len(r)-1]+=1
  for j,z in enumerate(r):
   assert tuple(z) not in states and min(z)>0
   states.add(tuple(z))
   key=tuple(z)
   if name in panels:key=probes(panels[name],z)
   assert seen.setdefault(key,(x,j))[0]==x
   if name=='resume':assert seen[key]==(x,j)
   if name=='adaptive':
    for typ in ['raw','joint']:
     tr=A[typ];n=0
     while isinstance(tr,list):
      m=tr[0];assert typ=='joint' or not (m&255 and m>>8)
      tr=tr[1+probes([m],z)];n+=1
     assert n<=dict(raw=15,joint=11)[typ]
     sortedCuts=[(x0,i0)for x0 in range(1,256)for i0 in range(len(p[str(x0)]))]
     assert sortedCuts[tr]==(x,j)
    a,b,c,f=lookup[tuple(z)]
    assert (a,b,c)==(code(z),x,j)
    assert f==(a^code(r[j+1]) if j+1<len(r) else 0)
   if j:
    m=[u^v for u,v in zip(z,r[j-1])]
    assert m.count(0)==1 and sum(m) in menu
    assert any(hit(u,v)for u,v in zip(m,z))
 assert max(L)==6
 print(name,len(states),sorted(L.items()))
# An oracle-free check of the hot-pair lower bound. The kernel toggles both by t.
# Enumerate joint side paths of length at most five without enumerating all histories.
def between(x):
 return [x^a for a in menu if hit(x,a)]
def walks(x,y,n):
 if n==0:
  if x==y:yield [x]
 elif n==1:
  if y^x in menu and hit(y,x):yield [x,y]
 else:
  for z in between(x):
   for p in walks(z,y,n-1):yield [x]+p
def short_options(x):
 s=x^t
 for n in (4,5):
  for l in range(2,n-1):
   for L in walks(x,t,l):
    for H in walks(t,x,n-l):
     for seq in I.combinations(range(n),l):
      if 0 in seq or n-1 not in seq:continue
      a=b=0;hist=[]
      for i in range(n+1):
       hist.append((L[a],H[b]))
       if i in seq:a+=1
       else:b+=1
      yield hist
n=0
for x in menu[:-1]:
 if hit(t,x):
  for p in short_options(x):
   n+=1
   assert (x,x) in p or (x^t,x^t) in p or any((a^t,b^t) in p for a,b in p)
print(n,'short hot paths rejected')
# Silent skips and two-hit cancellation.
assert all((x^a)^a==x and hit(x^a,a) for a in menu for x in V if hit(x,a))
print('PASS')
