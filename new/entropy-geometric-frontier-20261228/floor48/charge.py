"""The actual rank-eight J in the historical bit order."""
from itertools import product
from fractions import Fraction as F
from collections import Counter,defaultdict
from pathlib import Path
import json
assert __debug__
J=[22,41,73,134,97,146,148,104]
def B(a,b):return sum((b&c).bit_count() for i,c in enumerate(J) if a>>i&1)%2
def q(a):return (a.bit_count()+sum((a&c).bit_count()for i,c in enumerate(J)if a>>i&1)//2)%2
V=list(range(256));M=list(filter(q,V));I=[1<<i for i in range(8)]
def turn(a,x):return x^a if B(a,x) else x
E={x:[turn(a,x) for a in I]for x in M}
def load(n):return json.loads(Path(n+'.json').read_text())
def signs(path):
 c=Counter(path)
 return [(2*q(d)-1)*sum((1-2*B(x,d))*n for x,n in c.items())for d in V[1:]]
def follow(t,A):
 assert all(B(x,y) and x^y in A for x,y in zip(t,t[1:]+t[:1]))
 return [x^y for x,y in zip(t,t[1:]+t[:1])]
def euler():
 adj={x:[] for x in M}
 for x,y,v,w in load('flow'):
  assert x^y in I and B(x,y) and v>=0 and w>=0
  adj[x]+=[y]*v;adj[y]+=[x]*w
 stack=[1];path=[]
 while stack:
  x=stack[-1]
  if adj[x]:stack.append(adj[x].pop())
  else:path.append(stack.pop())
 assert path.pop()==path[0] and all(not v for v in adj.values())
 return path[::-1]
def main():
 assert J==[sum(B(x,y)<<i for i,y in enumerate(I))for x in I]
 assert all(q(x^y)==q(x)^q(y)^B(x,y) for x,y in product(V,repeat=2))
 assert {x^y for x in M for y in M}==set(V)
 assert all(B(255,x)==x.bit_count()%2 for x in V) and not q(255)
 assert all(B(l,x)==(x>>i&1)for i,l in enumerate(J)for x in V)
 sets=[I]
 for i in range(3):
  t=sets[-1];sets.append(sorted(set(t)|{x^y for x in t for y in t if B(x,y)}))
 assert list(map(len,sets))==[8,20,68,120] and sets[-1]==M
 X={I[0]}
 while True:
  Y=X|{y for x in X for y in E[x]}
  if Y==X:break
  X=Y
 assert X==set(M)
 assert signs(M)==[8]*255
 N={x:{y for y in M if B(x,y)}for x in M}
 assert all(len(N[x]&N[y])==(56 if x==y else 24+4*B(x,y))for x,y in product(M,repeat=2))
 degree={x:8-E[x].count(x)for x in M}
 assert set(x for x in M if degree[x]==1)==set(J)
 print('Native closure',list(map(len,sets)),'degree hist',sorted(Counter(degree.values()).items()))
 match=load('matching')
 assert sorted(match)==M and all(B(x,y)and x^y in I+[3]for x,y in zip(M,match))
 pure=euler();follow(pure,I)
 assert len(pure)==896 and all(pure.count(x)==8-x.bit_count()%2 for x in M)
 assert signs(pure)==[0 if d==255 else 56 if d.bit_count()%2 else 64 for d in V[1:]]
 t=load('tour8')
 assert sorted(t)==M
 actors=follow(t,I+[3,252])
 hits=[i for i,a in enumerate(actors) if a in (3,252)]
 assert len(hits)==8 and all(t[i].bit_count()%2 for i in hits)
 assert all(B(u,v) for u,v in [(1,2),(32,128),(16,160),(8,176),(4,184),(64,188)])
 print('Clock witnesses, original and extended',len(pure),len(t),'even moves',hits)
 # Local arbitrary starting rotors, no height schedule. Count attempted pre-states.
 order={x:list(range(8)) for x in M}
 rotors={x:0 for x in M}
 seen={};rot=[];x=1
 while True:
  key=x,bytes(rotors.values())
  if key in seen:break
  seen[key]=len(rot)
  a=I[order[x][rotors[x]]];rotors[x]=(rotors[x]+1)%8
  rot.append([x,a]);x=turn(a,x)
  assert len(rot)<100000
 loop=rot[seen[key]:]
 assert len(loop)==960 and len(set(map(tuple,loop)))==960
 succ=[z for z,a in loop if B(z,a)]
 assert Counter(succ)==Counter(degree) and len(succ)==448
 print('Local pointer transient, period, hits, min signed numerator',seen[key],len(loop),len(succ),min(signs(succ)))
 # All lengths on the 120-state cycle. Worst over all windows and differences.
 D=[[ (2*q(d)-1)*(1-2*B(x,d)) for x in t] for d in V[1:]]
 worst=[]
 for n in range(1,121):
  sub=[]
  for i,c in enumerate(D):
   s=sum(c[:n]);low=s;loc=0
   for j in range(1,120):
    s+=c[(j+n-1)%120]-c[j-1]
    if s<low:low=s;loc=j
   sub.append((low,i+1,loc))
  worst.append(min(sub))
 assert worst[-1][0]==8
 last=max(n+120*(-s//8)for n,(s,d,j)in enumerate(worst,1) if s<=0)
 print('Last window length with wrong or zero sign',last)
 # Full height: sparse actual Q plus eight. Counts are integers.
 R=[];w={x:int(x in I)for x in M}
 for k in range(10):
  h=sum(w.values())
  v=[(2*q(d)-1)*sum((1-2*B(x,d))*w[x]for x in M)for d in V[1:]]
  R.append([str(h),[str(w[x])for x in M],list(map(str,v))])
  print('Round',k,'population bits',h.bit_length(),'min score / total',round(min(v)/h,9))
  w={x:int(x in I)+sum(w[y]*w[x^y]for y in N[x])for x in M}
  if k==4:
   z=[120*int(v)-h for v in R[-1][1]]
   plus=[4*v+sum(u for a,u in zip(M,z) if B(a,x))for x,v in zip(M,z)]
   assert h>=2**32 and sum(v*v for v in z)*200**2<(120*h)**2
   assert sum(v*v for v in plus)*250**2>(1440*h)**2
  if k>=4:assert 18*min(v)>h
 assert F(18,40000)/(F(2,7)-F(4,25))<F(1,250)
 Path('panel.json').write_text(json.dumps(dict(J=J,M=M,sets=sets,short=t,actors=actors,pure=pure,rotor=rot,
      transient=seen[key],succ=succ,scores=[signs(a)for a in (pure,t,succ)],windows=worst,last=last,rounds=R),separators=(',',':'))+'\n')
if __name__=='__main__':main()
