from pathlib import Path
from collections import defaultdict,Counter
import json,math,re
def get(s):return json.loads(Path(s).read_text())
base='../obl-reconciliation-20261220/proof/'
old=get(base+'storage.json');cards=get(base+'cards.json');dem=get(base+'privacy.json')['studies'];late=get('../obl-final-20261220/loss.json')
def rank(X):
 d={};return tuple(d.setdefault(x,len(d)) for x in X)
def groups(w):
 g=defaultdict(list)
 for i,a in enumerate(w):g[a].append(i)
 return list(g.values())
def cost(w,q):return max(len({q[i]for i in I})for I in groups(w))
def factor(w,q):return cost(w,q)==1
def col(w,q):
 a=defaultdict(dict);return [a[x].setdefault(y,len(a[x]))for x,y in zip(w,q)]
def common(w,q):
 d=list(range(len(w)))
 for a in (w,q):
  for I in groups(a):
   z={d[i]for i in I};t=min(z);d=[t if u in z else u for u in d]
 return rank(d)
def width(q):return len(set(q))
def read(i):
 c=cards[i-1];s=old[i-1];t=late[i-1];assert s['study']==t['i']==i
 def val(a):return rank(zip(*(r for k in re.findall(r'\w+',a) for r in c['values'][k])))
 ds=[(val(a),val(b))for a,b in dem[i-1]['demands']]
 w=rank(s['store']);q=rank(zip(*(y for x,y in ds)))
 assert list(q)==t['lostStore'] and list(w)==json.loads(re.search(r'read fixed = (\[.*\])',Path('../ActiveObservatory/store/%s.obl'%i).read_text())[1])
 L=[next(r['label']for r in s['release']if j in r['readers'])for j in range(len(ds))]
 for (x,y),l in zip(ds,L):assert factor(w,l)and factor(tuple(zip(x,l)),y) and factor(tuple(zip(x,y)),l)
 return w,q,ds,L
def search(q,ds,lower):
 # Unassigned classes have individual labels until they are merged.
 n=width(q);checks=0
 for k in range(lower,n+1):
  for cap in range((n+k-1)//k,n+1):
   lab=list(range(-n,0))
   def walk(j,top):
    nonlocal checks
    if top+n-j<k:return
    for a in range(min(top+1,k)):
     if lab.count(a)>=cap:continue
     lab[j]=a
     w=tuple(lab[z] for z in q)
     ls=[common(w,y)for x,y in ds];checks+=1
     if all(factor(tuple(zip(x,l)),y)for (x,y),l in zip(ds,ls)):
      if j+1==n:return w,ls
      z=walk(j+1,max(top,a+1))
      if z:return z
     lab[j]=j-n
   got=walk(0,0)
   if got:return got+(checks,)
 raise AssertionError()
def compute():
 a=[]
 for i in range(1,63):
  w,q,ds,L=read(i);z,V,m=search(q,ds,width(w))
  assert factor(q,z) and factor(tuple(zip(*V)),z)
  b=col(w,q);d=col(z,q)
  assert factor(tuple(zip(w,b)),q) and factor(tuple(zip(z,d)),q)
  assert width(b)==cost(w,q) and width(d)==cost(z,q)
  a.append(dict(i=i,old=width(w),stable=width(z),full=width(q),patch=width(b),future=width(d),pairs=width(tuple(zip(w,q))),unsafe=[j for j,((x,y),l) in enumerate(zip(ds,L))if not factor(y,l)],legacy=w,aux=b,first=z,later=d,releases=V,tried=m))
 for k in ['old','stable','full','patch','future','pairs']:
  p=math.prod(r[k]for r in a);print(k,p,(p-1).bit_length(),Counter(r[k]for r in a))
 for k,l in [('patch',None),('future',None),('stable','old'),('pairs','full')]:
  print(k, [r['i'] for r in a if r[k]>(r[l] if l else 1)])
 print('unsafe',sum(len(r['unsafe'])for r in a),sum(bool(r['unsafe'])for r in a))
 Path('migrate.json').write_text(json.dumps(a,indent=1))
if __name__=='__main__':compute()
