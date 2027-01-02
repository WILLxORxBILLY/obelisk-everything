# 100 x and 100 y, as in the note: product of (1 - m/k) along runs
from two_lib import *
rng=random.Random(5); ks,prs=frame(2,[(0,1)])
for name,rule in (('doubling',lambda N,k,t:N),('N -> N^1.4',lambda N,k,t:int(float(N)**1.4)-N),('N -> N^1.6',lambda N,k,t:int(float(N)**1.6)-N),('N -> N^1.8',lambda N,k,t:int(float(N)**1.8)-N),('N -> N^1.9',lambda N,k,t:int(float(N)**1.9)-N),('share 1/(t+2)^2',lambda N,k,t:k//(t+2)**2),('share 1/(t+2)',lambda N,k,t:k//(t+2)),('one in ten',lambda N,k,t:k//10)):
    for stop in (10**40,10**100):
        try: R=[run(ks,prs,[100,100,0],rule,rng,stop) for _ in range(10)]
        except OverflowError: print(name,'overflow'); continue
        print(f'{name:18s} up to {stop:.0e}: never picked {sum(r[1] for r in R)/10:.4f}, beats {R[0][2]}, least k/N^2 {min(r[3] for r in R):.3f}')
# shares only (exact products), many beats
a=b=1.0
for t in range(10**6):
    a*=1-1/(t+2)**2; b*=1-1/(t+2)
print('share 1/(t+2)^2 for ever:',round(a,4),' share 1/(t+2):',b)
