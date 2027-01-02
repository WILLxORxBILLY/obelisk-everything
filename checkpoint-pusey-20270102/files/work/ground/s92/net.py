# One pair and random starts: all things up to n start items, their number and their net with the sign, for each meaning
import random
def run(B,beta,w,ms,N):
    # c[k][(m,e)] = weighted number of things with k start items
    c=[{} for _ in range(N+1)]
    for (m,e),x in w.items(): c[1][(m,e)]=c[1].get((m,e),0)+x
    for k in range(2,N+1):
        for i in range(1,k):
            for (p,e),x in c[i].items():
                for (r,f),y in c[k-i].items():
                    if B(p,r): key=(p^r,e^f^beta(p,r)); c[k][key]=c[k].get(key,0)+x*y
    return c
nx={1:2,2:3,3:1}; c=run(lambda a,b:a!=b,lambda a,b:int(a==nx[b]),{(1,0):1,(2,0):1},(1,2,3),9)
for m in (1,2,3): print('one x, one y | meaning',m,'| number by start items',[c[k].get((m,0),0)+c[k].get((m,1),0) for k in range(1,10)],'| net',[c[k].get((m,0),0)-c[k].get((m,1),0) for k in range(1,10)])
