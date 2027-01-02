# rules with chance, all alike, in which no run leaves anything out. One x, one y. Worst luck for [y,x]: it is passed over whenever it may be.
import random
def world(): return ['x','y'],{'x':1,'y':2}
def ready(T,m,upto=None):
    U=T if upto is None else T[:upto]
    return [(u,v) for u in U for v in U if m[u]!=m[v] and (u,v) not in m]
p=('y','x'); rng=random.Random(1)
# 1. alarm: all but one go at each beat, any one may stay; if one has waited 3 beats, all go
T,m=world(); wait={}; full=0
for beat in range(1,7):
    r=ready(T,m)
    for c in r: wait[c]=wait.get(c,0)+1
    if len(r)>3000: break
    if max(wait[c] for c in r)>3: go=r; full+=1
    else: go=[c for c in r if c!=(p if p in r else rng.choice(r))]
    if p in go: print('1. alarm rule, worst luck: [y,x] goes at beat',beat,'(a full beat)')
    for c in go: m[c]=m[c[0]]^m[c[1]]; T.append(c)
    if p in go: break
# the same rule with another run: the one passed over goes next time. No full beat is ever called
T,m=world(); last=None; longest=0; w={}
for beat in range(1,5):
    r=ready(T,m)
    for c in r: w[c]=w.get(c,0)+1
    longest=max([longest]+[w[c] for c in r])
    stay=rng.choice([c for c in r if c!=last]) if len(r)>1 else r[0]
    for c in r:
        if c!=stay: m[c]=m[c[0]]^m[c[1]]; T.append(c)
    last=stay
print('   another run of it: 4 beats, no full beat, longest wait',longest,'beats, one thing passed over at each beat')
# 2. shuffled blocks: one act at a time, each of the block as likely as any other; new ones wait for the next block
T,m=world(); acts=0; sizes=[]
for block in range(3):
    r=ready(T,m); rng.shuffle(r); sizes.append(len(r))
    for c in r: m[c]=m[c[0]]^m[c[1]]; T.append(c); acts+=1
print('2. shuffled blocks, one act at a time: after',acts,'acts all',len(T),'things up to 3 deep are there; blocks',sizes)
