from search import *
q,r=map(int,sys.argv[1:3]);tag=f"{q}-{r}R"
B,g,ks,ix,D=pack(q,r,"R")
v=np.load(os.environ["M"]+"/squared"+tag+".npz")
y=v['y']
for step in range(3):
 J=[];t=0
 for s in v['nodes']:
    j=ks.index(s);l=round((ix[j+1]-ix[j])**.5)
    h=y[t:t+l];t+=l
    J.append(2*(h@D[ix[j]:ix[j+1]].reshape(l,-1)).reshape(l,-1))
 J=np.vstack(J);b=y@J/2
 b[-1]+=1
 print(step,np.linalg.norm(b),len(y),max(abs(b*g)/g[-1]))
 dy,res,rank,s=la.lstsq(J.T,b,lapack_driver='gelsy',cond=1e-11)
 print(rank,np.linalg.norm(dy));y-=dy
np.savez(os.environ["M"]+"/sol"+tag,nodes=v['nodes'],y=y)
