import numpy as np
def near(b): s=np.zeros_like(b); s[1:]+=b[:-1]; s[:-1]+=b[1:]; s[:,1:]+=b[:,:-1]; s[:,:-1]+=b[:,1:]; return s
for T in (50,100,200,400):
    L=int(T*.72)+60; a=np.zeros((2*L+1,)*2); a[L,L]=1; b=.5*near(a)/1
    b=b/1.
    # standing start: 1 at one place, then half of the mean rule's step
    b=.25*near(a)
    for t in range(1,T): a,b=b,.5*near(b)-a
    print(T,'greatest %.4f'%max(np.abs(a).max(),np.abs(b).max()),'sum of squares, two beats %.3f'%((a*a).sum()+(b*b).sum()),'places above half the greatest',int((np.abs(b)>np.abs(b).max()/2).sum()))
