"""Bernstein derivative enclosures on analytic neighborhoods."""
from base import *
from check import neighborhoods
from multiprocessing import Pool
def check(arg):
 i,j,k,tag,box=arg
 eps=box[0][1]-box[0][0]
 a=Q('.4') if tag=='D' else Q('.5')
 m=(box[2][0]+box[2][1])/2
 point={x:S.sqrt(a),y:S.sqrt(a),z:m}
 F,Z,v,w=functions(i,j,k)
 co=cuts[k][2]
 if m==0:
  pay=Q('.425')+Q('.41')*(s+t-1)+Q('.618')*z
 elif m==Q('.2'):
  pay=Q(67,150)+3*(s+t-Q('.8'))
 elif m==Q('-.6'):pay=0
 else:pay=Q('.38') if k==1 else 1
 g=S.expand(F+pay*H+co*H.subs(z,-z))
 dim=3 if m==0 else 2
 axes=[x,y,z][:dim]
 assert all(g0.subs(point).simplify()==0 for g0 in [g]+[g.diff(u) for u in axes])
 ps=[pay,1-pay,rho*(pay+co)-v,rho*(pay+co)-v-Z*w]
 inward=1 if m<0 else -1
 ps.extend([inward*g.diff(z)]+[g.diff(u,q) for u in axes for q in axes])
 A,d=bc(array(ps),box)
 mn=lambda l:Q(min(A[l].flat),d)
 ab=lambda l:Q(max(map(abs,A[l].flat)),d)
 assert mn(0)>=0 and mn(1)>=0
 if abs(m)==1:
  assert k==0 or mn(4)>max(ab(2),ab(3))*eps
 else:
  assert min(mn(2),mn(3))>0,(arg,float(mn(2)),float(mn(3)))
  assert dim==3 or mn(4)>0
 if dim==3:
  good=all(mn(5+l*4)>sum(ab(5+l*3+n) for n in range(3) if l!=n) for l in range(3))
 else:
  good=mn(5)>0 and mn(8)>0 and (mn(5)*mn(8)>ab(6)**2 or (tag=='D' and (mn(6)>0 if i==j else max(A[6].flat)<0)))
 assert good,(arg,[(float(mn(l)),float(ab(l)))for l in range(5,len(ps))])
 return str(i)+str(j)+str(k)+' '+tag
if __name__=='__main__':
 with Pool(4) as pool:
  work=[pool.apply_async(check,((i,j,k,u,b),)) for i in range(2) for j in range(i,2) for k in range(6) for u,b in neighborhoods(i,j,k)]
  for r in work:print(r.get(),flush=True)
 print('Local certificates',len(work))
