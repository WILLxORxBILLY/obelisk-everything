"""Rational leaf generator. Terminate nonzero on any unresolved address."""
from base import *
from multiprocessing import Pool
def split(A,k):
 P=A.swapaxes(k,0);L=np.empty_like(P);R=np.empty_like(P)
 n=len(P)-1
 for i in range(n+1):
  L[i]=P[0]*(1<<(n-i)); R[n-i]=P[-1]*(1<<(n-i))
  P=P[:-1]+P[1:]
 return L.swapaxes(k,0),R.swapaxes(k,0)
def price(P):
 l,p=0,1; h,q=1,1
 for v,w in zip(P[:3].flat,P[3:].flat):
  if v>0 and w>0:continue
  if v<=0 and w<=0:return
  if v<=0 and l*(w-v)<=-v*p:l,p=-v,w-v
  if w<=0 and h*(v-w)>=v*q:h,q=v,v-w
 if l*q>=h*p:return
 # mediant improves strict positivity at the ends
 return (l+h,p+q)
def neighborhoods(i,j,k):
 if k>=6:return
 if i==1:
  r=Q(707106781,10**9);e=Q(1,5000)
  for u in [[-1],[-1],[0],[0],[],[1]][k]:
   yield 'W',((r-e,r+e),)*2+((u-e,u+e),)
 if i==0:return
 for u in [[],[],[Q('-.6')],[Q('.2')],[],[1]][k]:
  e=Q(1,40000)
  yield 'D',((T-e,T+e),)*2+((u-e,u+e),)
def make(code):
 i,j,k=map(int,code)
 ar=array(polys(i,j,k));box=(regions[i],regions[j],cuts[k][:2])
 B,d=bc(ar,box)
 R=[]
 local=list(neighborhoods(i,j,k))
 def visit(b,P,d,path):
  if len(path)>84:raise ArithmeticError((code,path,[(float(x),float(y)) for x,y in b]))
  for v,w in local:
   if all(x>=a and y<=c for (x,y),(a,c)in zip(b,w)):
    R.append((code,path,v,'',''));return
  if code=='003' and (sv:=max(min(P[:5].flat),min(min(P[0].flat),min(P[5:].flat))))>0:
   R.append((code,path,'knot','',str(Q(sv,d))));return
  for offset in range(0,len(P)-3 if code!='003' else 0,3):
   p=price(P[offset:offset+6])
   if not p:continue
   a,h=p
   slack=min((P[offset:offset+3]*(h-a)+P[offset+3:offset+6]*a).flat)
   assert slack>0
   R.append((code,path,offset//3,str(Q(a,h)),str(Q(slack,h*d))));return
  w=max(range(3),key=lambda i:(b[i][1]-b[i][0])*(2 if i<2 else 1))
  l,h=b[w];m=(l+h)/2
  for q,U in enumerate(split(P,w+1)):
   visit(b[:w]+(((m,h) if q else (l,m)),)+b[w+1:],U,d*(1<<(P.shape[w+1]-1)),path+str(q))
 visit(box,B,d,'')
 return R
if __name__=='__main__':
 roots=[a+str(k)for a in ['00','01','11']for k in range(8)]
 with Pool(4) as pool:
  work=[pool.apply_async(make,(r,)) for r in roots]
  rows=[]
  for r,t in zip(roots,work):
   data=t.get()
   print(r,len(data),max(len(v[1])for v in data),sum(v[2] in ['W','D'] for v in data),flush=True)
   rows.extend(data)
 if len(roots)==24:
  with open('cells.csv','w') as f:
   w=csv.writer(f,lineterminator='\n')
   w.writerow(['root','address','lower','mix','slack'])
   w.writerows(rows)
  print('PASS',len(rows))
