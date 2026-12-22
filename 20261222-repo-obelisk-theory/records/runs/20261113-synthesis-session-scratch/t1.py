from lat import *
n=5; imax=3*n
K=rates(n,imax)
bad=[]
for x,out in K.items():
    c=sum(r*(d(y,n)-d(x,n)) for y,r in out.items())
    full=len(out)==4
    r=(x[0]+F(1,2))/n
    if x[0]==imax-1: continue
    tag = 'full' if full else 'part'
    if full: assert c==1/(n*n*r),(x,c)
    else: print(x,tag,c, float(c*n))
