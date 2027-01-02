from sat import *
c=('u','v'); two=[(('u','v'),1),(('v','u'),1)]; L1=['u','v',c]; C2=[(a,b) for a in L1 for b in L1]; 
print("sanity, two-way start alone must be possible:",check(['u','v'],[c],two))
print("u silent to [u,v]:",least(['u','v'],[c],two+[(('u',c),0)],C2,3,60,True))
C3=[d for d in C2 if d!=c]; deep=C2+[(d,a) for d in C3 for a in L1]+[(a,d) for d in C3 for a in L1]
if not least(['u','v'],[c],two+[(('u',c),0)],C2,2,20): print("deeper:",least(['u','v'],[c],two+[(('u',c),0)],deep,3,70))
