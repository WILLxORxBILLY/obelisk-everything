from lib import *
import pickle,sys
k,s=sys.argv[1:3]; F=FAMS[k]; f,r,lab,l=pickle.load(open('best_%s_%s.pkl'%(k,s),'rb'))
neg,eig,ratio,A,x0,v=r
print(k,'min x0/A',f,'neg',neg,'eig',eig)
for o in range(lab.max()+1):
    I=np.where(lab==o)[0]; print('orbit',o,'size',len(I),'members',[format(F.S[i],'06b') for i in I][:12],'A %.6g x0 %.6g v %.6g'%(A[I[0]],x0[I[0]],v[I[0]]))
