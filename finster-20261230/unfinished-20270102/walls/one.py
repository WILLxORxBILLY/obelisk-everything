import numpy as np, itertools
def pt(w,xi,dl):
    a=1-dl*dl; p2=(a-np.sqrt(a*a-4*xi*xi))/2; p=p2**.5; s0=(a-p2)**.5/2; s,k=(p+dl)/2,(p-dl)/2; return np.array([w/2+s0+s,w/2+s0-s,w/2-s0+k,w/2-s0-k]),s0,s,k
A=pt(.703,.0138,.0077); B=pt(.697,.0071,-.0005); E=lambda l,w:(lambda X:X*X-.25-(X**3).sum()*X)(l-w/2)
a,b=A[0],B[0]; Ea,Eb=E(a,.703),E(b,.697); print('x eig',a.round(5),'E',Ea.round(5)); print('y eig',b.round(5),'E',Eb.round(5)); D4=4*abs(a.prod()*b.prod())**.25
for p in itertools.permutations(range(4)):
    p=list(p); l=a*b[p]; S=abs(l).sum(); 
    if abs(l.sum()+S)<1e-9 or abs(l.sum()-S)<1e-9: print(p,'t/S %+.0f S-4rD %.2e EE %.2e'%(l.sum()/S,S-D4,(Ea*Eb[p]).sum()),'sizes',abs(l).round(5))
