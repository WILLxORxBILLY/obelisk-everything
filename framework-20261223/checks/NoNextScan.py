"""Step 154. Many pairs x, y that are silent to each other, each on the outside clock of step 150: every ready comparison waits by itself, all alike. Shown: when the first of the pairs has run out,
that is, has done endlessly many acts, in mean waits of one comparison. After 60 acts what is left is replaced by its mean, 3/(2n). Fixed seed. Python standard library only.
Agent-written, Dec 30, 2026."""
import random
random.seed(154)
def runs_out(cut):
    x=[1,1,0]; T=0.; n=0
    while n<60:
        r=[2*x[1]*x[2]-x[0]+1,2*x[2]*x[0]-x[1]+1,2*x[0]*x[1]-x[2]]; k=sum(r); T+=random.expovariate(k); n+=1
        if T>cut: return T
        u=random.randrange(k); i=0 if u<r[0] else 1 if u<r[0]+r[1] else 2; x[i]+=1
    return T+1.5/n
for run in (1,2,3):
    best=9.; t=0; o=[]
    for N in (1,10,100,1000,10000,100000,1000000):
        while t<N: best=min(best,runs_out(best)); t+=1
        o.append((N,round(best,3)))
    assert o[-1][1]<o[2][1]; print('(number of pairs, the first runs out at):',o,flush=True)
