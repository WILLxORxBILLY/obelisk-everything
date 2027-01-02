import numpy as np,sys,json
f=np.load(sys.argv[1])
D=f['arr_4'].shape[0]
V=[np.rint(f[k]*10**9).astype(int)for k in f]
for m in V:
 m[:]=np.tril(m)+np.tril(m,-1).T
for i,x,y in [(0,4,2.3),(1,4,4)]:
 V[i][0,0]=int(x*1e9)
 V[i][1,0]=V[i][0,1]=int(y*1e9)
for i,j,a,b in [(1,4,.625,.96),(2,3,.625,.29)]:
 for k,c in enumerate([a,b]):
    d=len(V[i])-D;e=len(V[j])-D
    V[j][e+k,e]=V[j][e,e+k]=int(c*1e9)-V[i][d+k,d]
print(D, min(min(np.linalg.eigvalsh(m)) for m in V))
json.dump([x.tolist()for x in V],open('blocks.json','w'))
