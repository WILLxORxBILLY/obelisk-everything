# odds that look at the two only: weight r^(start items in the new thing), r=1/16. names nothing. one at a time. one x, one y.
import random,sys
def run(acts,rng):
    # things by code: list of (mean,size,made-key); classes by (mean,size) counts for speed; keep exact things only up to size 4
    th=[('x',1,1),('y',2,1)]; done=set(); cnt=0
    rd=[]
    def add(i):
        for j in range(len(th)):
            for p in ((i,j),(j,i)):
                if i!=j or True:
                    if th[p[0]][1]!=th[p[1]][1]: rd.append((p,16.0**-(th[p[0]][2]+th[p[1]][2]-2)))
    add(0); rd.clear(); add(1)
    rd2=[(p,w) for p,w in dict(rd).items()]
    rd=rd2
    small=[]
    for n in range(acts):
        tot=sum(w for _,w in rd); r=rng.random()*tot
        for k,(p,w) in enumerate(rd):
            r-=w
            if r<=0: break
        rd.pop(k); i=len(th); th.append(((th[p[0]][0],th[p[1]][0]),th[p[0]][1]^th[p[1]][1],th[p[0]][2]+th[p[1]][2]))
        for j in range(len(th)-1):
            if th[j][1]!=th[i][1]:
                w=16.0**-(th[i][2]+th[j][2]-2); rd.append(((i,j),w)); rd.append(((j,i),w))
    return th
rng=random.Random(1)
from collections import Counter
for acts in (6,40,150):
    c=Counter(); R=200 if acts<100 else 60
    for _ in range(R):
        for t in run(acts,rng): c[t[2]]+=1
    print('acts',acts,'mean number made with 2,3,4 start items',[round(c[k]/R,2) for k in (2,3,4)],'of 2, 8, 34?')
