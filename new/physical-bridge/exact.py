from bridge import *
import math
def finite(U):
 D=int(sp.ilcm(*(x.q for x in U)))
 A=np.array(D*U,dtype=np.int64)
 W=signed()
 def obs(A):
  return W@((A.T@J[L]@A).reshape(10,256)@flat[Z].T).T
 Y=obs(A)
 unit=16*D**2
 assert np.max(abs(Y))<=unit
 counts=[len(set(y)) for y in Y.T]
 assert max(counts)<4320
 pairs=[(i,j) for i,j in it.combinations(range(10),2) if len(set(map(tuple,Y[:,[i,j]])))==4320]
 assert pairs
 def gap(y):
  # sorted first component bounds the search, exact integer distances
  order=np.argsort(y[:,0],kind='stable');y=y[order]
  best=2*unit+1
  for i in range(len(y)-1):
   stop=np.searchsorted(y[:,0],y[i,0]+best)
   if stop<=i+1:continue
   z=np.max(abs(y[i+1:stop]-y[i]),axis=1)
   d=int(z.min())
   if d<best: best=d;ex=[int(order[i]),int(order[i+1+np.argmin(z)])]
  return best,ex
 d,winner=max((gap(Y[:,[i,j]])[0],(i,j)) for i,j in pairs)
 allgap,w=gap(Y)
 initial=W[:,[Z.index(x) for x in L]]
 assert len(set(map(tuple,initial)))==101
 return dict(unit=unit,single=counts,exact_pairs=len(pairs),pair=[L[i] for i in winner],
             gap=d,all_gap=allgap,closest=w,initial_classes=101)
def certify(U):
 # B is a numerical proposal only. Certify both Frobenius estimates with integers.
 D=int(sp.ilcm(*(x.q for x in U)));A=np.array(D*U,dtype=object)
 W=J[L].astype(object);H=[];F=[]
 for j in range(14):
  z=W.reshape(10,256)@flat[Z].T
  H.extend(z*D**(26-2*j));F.extend(z/(16*D**(2*j)))
  W=A.T@W@A
 H=np.array(H,dtype=object);d=16*D**26
 assert np.array_equal(np.asarray(H%P,dtype=np.int64)*pow(d,-1,P)%P,np.vstack(list(read(U))))
 m=10**6
 R=np.rint(m*np.linalg.pinv(np.array(F,float))).astype(np.int64).astype(object)
 r=R@H-m*d*np.eye(135,dtype=object)
 assert sum((r*r).flat)*1000**2 < (m*d)**2
 assert sum((R*R).flat)<(60*m)**2
 for sign in (1,-1):
  V=U+sign*I
  assert all((V.T*V-I/400)[:j,:j].det()>0 for j in range(1,17))
 return dict(denominator=D,coeff_error_bound=61,vector_gap_lower='1/20')
def blind():
 K=bank(E)+bank(E[:3]);U=cay(K)
 rank=stats(U)[0][-1]
 assert rank==134
 cols=[K**(2*i) for i in range(8)]
 mat=sp.Matrix([[sum(g.multiply_elementwise(c)) for c in cols] for g in [I]+[sp.Matrix(J[x]) for x in L]])
 v,=mat.nullspace()
 v=list(map(int,v*sp.ilcm(*(a.q for a in v))))
 X=sum((a*c for a,c in zip(v,cols)),sp.zeros(16))
 assert X==X.T and X*K==K*X and X.trace()==0 and X.det()!=0
 assert all(sum(X.multiply_elementwise(sp.Matrix(J[g])))==0 for g in L)
 c=[int(sp.sign(x)) for x in X.charpoly().all_coeffs() if x]
 pos=sum(a!=b for a,b in zip(c,c[1:]))
 assert sorted([pos,16-pos])==[6,10]
 return dict(rank=rank,polynomial=v,positive=pos,negative=16-pos)
def main():
 K=bank(E);assert K.rank()==10
 r2=[[1,8],[2,4,16,32,64,128]]
 U2=route(r2);assert (U2-I).rank()==10
 a,b=stats(U2);assert a[11]==120 and b[10]==110
 results=dict(two=[r2,a,b],weighted=blind(),contacts={})
 for x,y in it.combinations(E,2):
  if not B(x,y):continue
  H=K+sp.Matrix(J[x^y]);A=stats(cay(H))[0][-1]
  cols=[H**(2*i) for i in range(8)]
  R=sp.Matrix.hstack(*(c.reshape(256,1) for c in cols))
  loss=R.rank()-(sp.Matrix(flat[[0]+L])*R).rank()
  assert (A==135)==(loss==0)
  results['contacts'][x^y]=[A,loss]
 R=list(plans());assert len(R)==48
 U=route(R[0])
 results.update(plan=R[0],bounds=certify(U),finite=finite(U),routes=[])
 print(results,flush=True)
 for plan in R:
  v=route(plan)
  a,b=stats(v)
  assert a==[10*i for i in range(1,14)]+[135] and b==a[:-2]+[128]
  assert (v-I).det() and (v+I).det()
  results['routes'].append([plan,a,b])
 (data/'certificate.json').write_text(json.dumps(results,indent=1)+'\n')
 print('PASS',len(R))
if __name__=='__main__':main()
