import random,sys,time
sys.setrecursionlimit(200000); random.seed(1)
class Big(Exception): pass
cnt=0
def draw(k,q,cap):
    global cnt
    if random.random()<q: cnt+=1; return [(random.randrange(k),random.choice((1,-1)))]
    while True:
        a=draw(k,q,cap); b=draw(k,q,cap)
        if len(a)+len(b)>cap: raise Big
        t=[0]*k
        for i,s in a: t[i]+=s
        for i,s in b: t[i]+=s
        if any(t): a.extend(b); return a
for k,q in ((1,.617),(3,.5264)):
    for cap in (50,120,500):
        cnt=0; t=time.time(); n=0; big=0
        while time.time()-t<4:
            try: draw(k,q,cap); n+=1
            except Big: big+=1
        print(k,q,cap,'done',n,'too big',big,'items drawn',cnt,flush=True)
