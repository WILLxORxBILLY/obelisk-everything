import random
random.seed(154)
def runs_out(cut):
    """one pair, from x and y: the time on an outside clock (in mean waits) until all acts are over; stop early if above cut. The tail after n acts is replaced by its mean 3/(2n)."""
    x=[1,1,0]; T=0.; n=0
    while n<60:
        r=[2*x[1]*x[2]-x[0]+1,2*x[2]*x[0]-x[1]+1,2*x[0]*x[1]-x[2]]; k=sum(r); T+=random.expovariate(k); n+=1
        if T>cut: return T
        u=random.randrange(k); i=0 if u<r[0] else 1 if u<r[0]+r[1] else 2; x[i]+=1
    return T+1.5/n
best=9.; t=0
for N in (1,10,100,1000,10000,100000,1000000):
    while t<N: best=min(best,runs_out(best)); t+=1
    print('of',N,'pairs that are silent to each other, the first runs out at',round(best,3),flush=True)
