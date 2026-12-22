"""Exact storage and audience grouping with any one prior column missing.
A sender has a complete row. The same output must work before and after loss."""
from sources import *
from itertools import combinations
from math import prod
from collections import Counter
def rank(xs):
 d={};return tuple(d.setdefault(x,len(d))for x in xs)
def sets(k):
 if not k:yield [];return
 for p in sets(k-1):
  yield p+[[k-1]]
  for i in range(len(p)):yield p[:i]+[p[i]+[k-1]]+p[i+1:]
def test(x,d,s,old,t):
 n=x['n'];pairs=list(combinations(range(n),2));V=x['values'];sid=d['study']
 def cols(expr):return [v for u in re.findall(r'\w+',expr)for v in V[u]]
 def label(d):return rank(zip(*d)) if d else (0,)*n
 req=[(cols(a),label(cols(b))) for a,b in d['demands']]
 assert len(req)==len(t['demands'])
 E=[];N=[];audit=[]
 first=(D.parent/'ActiveObservatory/store'/f'{sid}.obl').read_text()
 lab=[tuple(json.loads(l)) for l in re.findall(r'read fixedOutput\d+ = (\[[^\n]+\])',first)]
 for j,(r,q) in enumerate(req):
  p=next(lab[i] for i,g in enumerate(old['groups'])if j in g)
  def check(v):
   return [all(v[a]!=v[b] or p[a]!=p[b] or q[a]==q[b] for a,b in pairs),all(v[a]!=v[b] or q[a]!=q[b] or p[a]==p[b]for a,b in pairs)]
  assert all(check(label(r)))
  empty=check((0,)*n);assert empty==t['demands'][j]
  masks=[label(r[:k]+r[k+1:]) for k in range(len(r))]or[label(r)]
  one=[all(y)for y in zip(*map(check,masks))]
  audit.append(dict(demand=j,one=one,empty=empty,columns=len(r)))
  same={(a,b)for a,b in pairs if any(v[a]==v[b]for v in masks)}
  E.append({(a,b)for a,b in same if q[a]==q[b]});N.append(same-E[-1])
 def possible(ids,w):
  eq=list(w)
  for j in ids:
   for a,b in E[j]:
    u,v=eq[a],eq[b]
    if u!=v:eq=[u if z==v else z for z in eq]
  if any(eq[a]==eq[b]for j in ids for a,b in N[j]):return None
  return rank(eq)
 def allok(w):return all(possible([j],w)!=None for j in range(len(E)))
 def joint(k):
  # Enumerate all partitions up to color permutation, pruning by monotone infeasibility.
  bad=set.union(*N);order=sorted(range(n),key=lambda i:-sum(i in p for p in bad))
  def search(l,w,colors):
   if l==n:return rank(w)
   a=order[l]
   for c in range(min(colors+1,k)):
    u=w[:];u[a]=c
    if allok(u):
     z=search(l+1,u,max(colors,c+1))
     if z:return z
  return search(0,[-1-i for i in range(n)],0)
 q=[u for r,u in req];full=label(q);ub=max(full)+1;assert ub==t['q']
 lo=s['count'];assert lo==old['fixed']
 best=None
 for k in range(1,ub):
  best=joint(k)
  if best:break
 if not best:best=full
 assert allok(best) and max(best)+1>=lo
 grouping=min((p for p in sets(len(req)) if all(possible(g,range(n))!=None for g in p)),key=len)
 alone=len(set(q))
 return dict(i=sid,n=n,old=lo,one=max(best)+1,lost=ub,g0=d['channels'],g1=len(grouping),g2=alone,bits=sum(max(c).bit_length()for c in set(q)),audit=audit,oneStore=best,release=[possible([j],best)for j in range(len(E))],groups=grouping,answers=q,lostStore=full)
if __name__=='__main__':
 studies=[]
 for args in zip(get(R/'proof/cards.json'),get(R/'proof/privacy.json')['studies'],get(R/'proof/storage.json'),get(D.parent/'ActiveObservatory/store.json'),get(G/'return.json')):
  a=test(*args);studies.append(a);print(a['i'],a['old'],a['one'],a['lost'],flush=True)
 save('loss.json',studies)
 for k in ['old','one','lost']:
  p=prod(a[k]for a in studies);print(k,p,(p-1).bit_length(),sum(a[k]>a['old']for a in studies))
 for k in ['g0','g1','g2','bits']:print(k,Counter(a[k]for a in studies),sum(a[k]for a in studies))
 for k in ['one','empty']:print(k,Counter(tuple(r[k])for a in studies for r in a['audit']))

