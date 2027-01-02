# my own check: both orders of a pair together keep odd/even, and the signed amounts keep the start
import random
from collections import Counter
def word(a): return a                                  # meanings as bit pairs (z,x): sign of the product of two Pauli-like words
def c(u,v):                                            # +1/-1 for other pairs on one pair, antisymmetric: x*y=+z, y*z=+x, z*x=+y
    return {(1,2):1,(2,3):1,(3,1):1,(2,1):-1,(3,2):-1,(1,3):-1}.get((u,v),0)
def run(start,together,steps,seed):
    r=random.Random(seed); it=[(m,1) for m in start]; done=set(); hist=[]
    for _ in range(steps):
        W=[(i,j) for i in range(len(it)) for j in range(len(it)) if c(it[i][0],it[j][0]) and (i,j) not in done]
        if not W: break
        i,j=r.choice(W)
        for a,b in ((i,j),(j,i)) if together else ((i,j),):
            done.add((a,b)); it.append((it[a][0]^it[b][0],it[a][1]*it[b][1]*c(it[a][0],it[b][0])))
        sg=Counter(); [sg.update({m:s}) for m,s in it]
        ws=Counter(); [ws.update({it[i][0]^it[j][0]:it[i][1]*it[j][1]*c(it[i][0],it[j][0])}) for i in range(len(it)) for j in range(len(it)) if c(it[i][0],it[j][0]) and (i,j) not in done]
        hist.append((tuple(Counter(m for m,_ in it)[w] for w in (1,2,3)),tuple(sg[w] for w in (1,2,3)),tuple(sg[w]+ws[w] for w in (1,2,3))))
    return hist
odd=sg=bal=0; n=0; 
for seed in range(40):
    rr=random.Random(seed); st=[1,2]+[rr.randint(1,3) for _ in range(rr.randint(0,3))]; s0=tuple(Counter(st)[w] for w in (1,2,3))
    for a,s,b in run(st,True,25,seed): n+=1; odd+=any((x-y)%2 for x,y in zip(a,s0)); sg+=s!=s0; bal+=b!=s0
print('both orders together:',n,'moments | odd/even changed',odd,'| signed amounts changed',sg)
n=bal=0
for seed in range(40):
    rr=random.Random(seed); st=[1,2]+[rr.randint(1,3) for _ in range(rr.randint(0,3))]; s0=tuple(Counter(st)[w] for w in (1,2,3))
    for a,s,b in run(st,False,40,seed): n+=1; bal+=b!=s0
print('one order at a time:',n,'moments | signed present + signed waiting differs from the start',bal)
