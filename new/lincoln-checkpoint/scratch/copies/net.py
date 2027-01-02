import random
from collections import Counter
# signed words on r pairs: (x,z,s). One round = the start plus a trace for every ordered positive pair.
def pc(v): return bin(v).count('1')&1
def mul(p,q): return (p[0]^q[0],p[1]^q[1],(p[2]+q[2]+pc(p[1]&q[0]))&1)
def B(p,q): return pc(p[0]&q[1])^pc(p[1]&q[0])
def net(c):
    n=Counter()
    for (x,z,s),k in c.items(): n[(x,z)]+= -k if s else k
    return {k:v for k,v in n.items() if v}
random.seed(1); bad=tot=0
for r in (1,2,3):
    for _ in range(40):
        start=Counter((random.randrange(2**r),random.randrange(2**r),random.randrange(2)) for _ in range(random.randint(2,6)))
        start=Counter({w:k for w,k in start.items() if w[:2]!=(0,0)})
        cur=start
        for _ in range(3):
            new=Counter(start)
            for p,k in cur.items():
                for q,l in cur.items():
                    if B(p,q): new[mul(p,q)]+=k*l
            cur=new; tot+=1; bad+= net(cur)!=net(start)
print(f'signed count changed in {bad} of {tot} rounds (one, two and three pairs, random starts)')
for name,s in (('one of each',{(1,0,0):1,(0,1,0):1,(1,1,0):1}),('minimal start a, b',{(1,0,0):1,(0,1,0):1}),('three of each',{(1,0,0):3,(0,1,0):3,(1,1,0):3})):
    cur=Counter(s); out=[]
    for _ in range(4):
        out.append((sum(k for w,k in cur.items() if w[:2]==(1,1)),net(cur).get((1,1),0)))
        new=Counter(s)
        for p,k in cur.items():
            for q,l in cur.items():
                if B(p,q): new[mul(p,q)]+=k*l
        cur=new
    print(name,'| copies of "both" (all, net) by round:',out)
