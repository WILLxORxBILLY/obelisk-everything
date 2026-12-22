import sys
from fractions import Fraction as F
sys.path.insert(0,'arena')
import evaluate as A
import hosts as H
checks=columns=0
for n in (4,8):
 for constructor in H.HOSTS:
  h=constructor(n)
  sites=h.sites
  ix={s:i for i,s in enumerate(sites)}
  q=A.pooled(h)
  for i,s in enumerate(sites):
   for k in range(A.BINS):
    assert q[k][i]==F(int(h.x[s]//(n//4)==k)+int(h.y[s]//(n//4)==k),2)
  for g in ((F(0),F(1,4),F(1),F(4)) if h.has_partner else (F(0),)):
   l=A.generator(h,g)
   entries=[(s,t,c) for (s,t),c in h.links.items()]
   if g:
    entries += [(s,t,g*(h.vol[s]+h.vol[t])/2) for s,t in h.partner.items() if ix[s]<ix[t]]
   by_column={s:{} for s in sites}
   for s,t,c in entries:
    for k,flux in ((s,c/h.vol[s]),(t,-c/h.vol[t])):
     u=by_column[k]
     u[s]=u.get(s,0)-flux
     u[t]=u.get(t,0)+flux
   assert all(l[ix[s]][ix[k]]==by_column[k].get(s,0) for s in sites for k in sites)
   checks+=1
   columns+=len(sites)
flat=H.FlatMeridian(4)
a=A.prepare(flat,A.PREP_I); b=A.prepare(flat,A.PREP_II)
obs=[sum(m*F(2*flat.x[s]+1,8)*F(2*flat.y[s]+1,8) for s,m in zip(flat.sites,u)) for u in (a,b)]
assert obs==[F(13,64),F(11,64)]
assert A.mv(A.pooled(flat),a)==A.mv(A.pooled(flat),b)
print(f'{checks} exact generator comparisons, {columns} basis columns, all pooled bin coefficients agree; n=4 joint products: {obs[0]}, {obs[1]}')
