"""Compile seven-turn replacements by two singular three-spaces per actor."""
from bank import *
def codes(C,m):
 return tuple(sum(C[i][j]<<k for k,j in enumerate(m))for i in m)
def systems():
 T=json.loads(Path('evidence/templates.json').read_text())
 out={}
 for r in range(64):
  C=[1,3,5,9]
  for i,(j,k)in enumerate(combinations(range(4),2)):
   if r>>i&1:C[j]^=1<<k;C[k]^=1<<j
  G=[[par(x&y) for y in range(16)]for x in span(C)]
  good=[w for w in T if literal(w,G)=={0:8,3:8}]
  out[tuple(C)]=good
 print('Signed tables by number of matches',sorted(Counter(map(len,out.values())).items()))
 assert len(out)==64 and sum(not z for z in out.values())==18
 return out
def miss(a,b):return not par(a&B[b])
def search(C,H,h):
 def match(v):
  possible=H[codes(C,v)]
  if possible:
   s=span(v);return [s[i]for i in possible[0]]
 def gate(k,l):
  for b in A:
   if miss(h,b)or not(miss(k,b)and miss(l,b)):continue
   a=b^h
   v=match([a,b,b^k,b^l])
   if v:
    u=match([b,a,a^k,a^l])
    if u:return b,u,v
 P=[i for i in Sy if miss(i,h)]
 bag={}
 for k,l in combinations(P,2):
  if not miss(k,l)or k^l<l:continue
  z=gate(k,l)
  if z:bag[k,l,k^l]=z
 slots=[{},{}]
 for L in bag:
  for c in P:
   if c in L or any(not miss(z,c)for z in L):continue
   U=sorted(span([*L[:2],c]))[1:]
   planes=[(x,y,x^y)for x,y in combinations(U,2)if x^y>y]
   for j in U:
    for r,side in enumerate(slots):
     relevant=[k for k in planes if int(j not in k)==r]
     if not all(k in bag for k in relevant):continue
     i=next(x for x in U if x!=j)
     f=next(x for x in U if x not in [j,i,j^i])
     side[j]=dict(probes=[j,i,f],planes=[[list(k),*bag[k]]for k in relevant])
     if all(j in d for d in slots):return [d[j]for d in slots]
 raise ValueError(h)
def choose(rows,x):
 s=rows[par(x&rows[0]['probes'][0])]
 block=[j for j in s['planes']if not any(par(x&k)for k in j[0])][0]
 return block[2+par(x&block[1])],s['probes']+[block[1]]
def compile_all():
 H=systems()
 for name,L in [('parent',S),('integration',I)]:
  C=cocycle(L);compiled={};distinct=Counter()
  for h in A:
   t=search(C,H,h);compiled[h]=t
   assert t[0]['probes'][0]==t[1]['probes'][0]
   used=set();c=0
   for r in range(2):
    m=t[r];U=span(m['probes'])
    assert len(set(U))==8 and all(not Q(u) and miss(u,h)for u in U)
    assert len(m['planes'])==3+r
    for k,b,u,v in m['planes']:
     assert set(k)<set(U) and plus(k)==0
     for w in (u,v):
      assert len(w)==7 and len({*w,h})==8 and set(w)<=set(A)
      assert literal(w,C)=={0:8,h:8}
      for a in E:
       q=a
       for i in w:q=turn(i,q)
       assert q==turn(h,a)
      assert len(set(span(w)))==16
      # All active inputs, even outside the branch selecting the word.
      active=[x for x in V if len(set(run(w,x)))==8]
      assert len(active)==16 and sum(Q(B[x])for x in active)==4
      assert all(B[x]in span(w)for x in active if Q(B[x]))
   for x in V:
    if not par(x&h):continue
    w,R=choose(t,x)
    assert len(R)==4 and len(set(span([*R,h])))==32
    y=run(w,x)
    assert len(set(y))==8 and y[-1]==x^B[h]
    used.add(tuple(w));c+=1
   assert len(used)==14 and c==128
   distinct[set(span(t[0]['probes']))!=set(span(t[1]['probes']))]+=1
  save(name,compiled)
  print(name,'actors',len(compiled),'routes',len(compiled)*14,'positive inputs',128*len(compiled),'two different spaces',distinct[True])
if __name__=='__main__':compile_all()
