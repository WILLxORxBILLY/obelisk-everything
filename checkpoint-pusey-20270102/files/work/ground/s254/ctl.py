src=open('fly.py').read(); exec(src[:src.index("acts={'own turn'")])
# K = 0 exactly when all go one way; how long till apart; and the act that keeps the number only
rng=np.random.default_rng(1)
P=anyact()
for nm,act in (('own turn',lambda x,y,s:own(s)),('random, number and sum kept',lambda x,y,s:P[s])):
    par=0; near=[]
    for run in range(300):
        n=int(rng.integers(2,13)); s=start(n); one=len({a[2] for a in s})==1; par+=one
        for t in range(400): s=beat(s,act)
        L=list(s); d=max(sq(a[0]-b[0],a[1]-b[1]) for a in L for b in L)**.5; near.append((d,one))
    print(nm,'300 runs of 400 beats; all one way at the start:',par,'; least width at the end of the others: %.0f'%min(d for d,o in near if not o),'; greatest of those all one way: %.1f'%max([d for d,o in near if o] or [0]))
# number of meetings that change something, by beat
import collections
last=[]
for run in range(200):
    s=start(12); l=0
    for t in range(200):
        s2=beat(s,lambda x,y,z:P[z])
        fr={(x+W[i][0],y+W[i][1],i) for x,y,i in s}
        if s2!=fr: l=t+1
        s=s2
    last.append(l)
print('12 things, 200 runs: last beat at which an act changed anything: greatest %d, median %d'%(max(last),np.median(last)))
