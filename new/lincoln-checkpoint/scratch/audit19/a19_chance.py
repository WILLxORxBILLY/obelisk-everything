# step 146: chance picks among the ready comparisons (others, not done yet), all alike. Is a given one, [y,x], surely made in the end?
# Exact weight: run the process given that [y,x] is not yet done and multiply (1 - 1/k). k = ready comparisons. Only the counts of the three meanings matter.
import random
random.seed(19); R=400; N=20000; out={100:0,1000:0,N:0}
for _ in range(R):
    c=[1,1,0]; done=[0,0,0]                     # done[m]: ordered comparisons done that make meaning m
    w=1.0
    for n in range(1,N+1):
        r=[2*c[(m+1)%3]*c[(m+2)%3]-done[m] for m in range(3)]; k=sum(r)
        w*=1-1/k; r[2]-=1                        # leave [y,x] (makes x+y) out
        if w==0 or sum(r)==0: break
        t=random.randrange(sum(r)); m=0
        while t>=r[m]: t-=r[m]; m+=1
        done[m]+=1; c[m]+=1
        if n in out: out[n]+=w/R
print('chance that [y,x] is still not made after n acts:',{n:round(v,4) for n,v in out.items()},'| k grows like n^2, so the sum of 1/k ends')
