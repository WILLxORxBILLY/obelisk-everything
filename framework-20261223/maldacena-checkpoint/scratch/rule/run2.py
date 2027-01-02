from sat import *
c=('u','v'); two=[(('u','v'),1),(('v','u'),1)]; L1=['u','v',c]; t0=time.time()
C2=[(a,b) for a in L1 for b in L1 if (a,b)!=c]; f=two+[(('u',c),0)]
print("all of depth 2:",check(['u','v'],[c]+C2,f),round(time.time()-t0,1),flush=True)
C3=[(d,a) for d in C2 for a in L1]+[(a,d) for d in C2 for a in L1]
print("and one more on each:",len(C3),check(['u','v'],[c]+C2+C3,f),round(time.time()-t0,1),flush=True)
C4=[(a,b) for a in C2 for b in C2]
print("all of depth 3:",len(C3+C4),check(['u','v'],[c]+C2+C3+C4,f),round(time.time()-t0,1),flush=True)
