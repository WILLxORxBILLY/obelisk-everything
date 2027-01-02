from search import *
from split import components
q,r=map(int,sys.argv[1:3]);mode="" if r==8 else "R";tag=f"{q}-{r}"+mode
B,g,ks,ix,D=pack(q,r,mode)
p=os.environ['M']+'/'
v=np.load(p+os.getenv('START','zer')+tag+'.npz')
A=B[components()]/g/(B[unit,-1]/g[-1])
a=(A[5,5]-A[7,5])*2
if q==32:
    from split import first
    a=(4096*B[first()[5]]-256*B[first()[4]])/120/g/(B[unit,-1]/g[-1])-0.3*np.eye(1,len(g),len(g)-1)[0]
y=v['y']
for step in range(5):
    J=[];t=0
    for s in v['nodes']:
        j=ks.index(s);l=round((ix[j+1]-ix[j])**.5)
        h=y[t:t+l];t+=l
        J.append(2*(h@D[ix[j]:ix[j+1]].reshape(l,-1)).reshape(l,-1))
    J=np.vstack(J); b=y@J/2
    if not step:z=b[:-1]@a[:-1]/(a[:-1]@a[:-1])
    e=z*a-b;e[-1]-=1
    print(step,np.linalg.norm(e),z,len(y),max(abs(e*g)/g[-1]))
    dy,res,rank,s=la.lstsq(np.vstack([J,-a]).T,e,lapack_driver='gelsy',cond=1e-11)
    y+=dy[:-1];z+=dy[-1]
    print(rank,np.linalg.norm(dy))
    np.savez(p+'sol'+tag,nodes=v['nodes'],y=y)
