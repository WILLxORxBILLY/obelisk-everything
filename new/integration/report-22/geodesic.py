from carrier import run,short,original,central
basis=tuple(tuple(int(i==j)for j in range(6))for i in range(6))
sums=tuple(tuple((2*a-b)%3 for b in range(3))for a in range(3))
def advance(v,k,back):
 a,b=v[k:k+2]
 pair=(b,tuple(sums[y][x]for x,y in zip(a,b))) if back else (tuple(sums[x][y]for x,y in zip(a,b)),a)
 return v[:k]+pair+v[k+2:]
def shortest(w):
 goal=tuple(zip(*(run(v,w)for v in basis)))
 D=[{basis:''},{goal:''}]
 last=[[basis],[goal]]
 for i in range(45):
  j=i%2;V=[];A=D[j];B=D[j^1]
  for v in last[j]:
   for k in range(5):
    y=advance(v,k,j)
    if y in A:continue
    A[y]=A[v]+str(k) if not j else str(k)+A[v]
    if y in B:return D[0][y]+D[1][y],len(A)+len(B)
    V.append(y)
  last[j]=V
for g,h in zip(original+[central],short+[central]):
 s,_=shortest(g)
 print('positive minimum',len(s),s)
 assert len(s)==len(h)
