# separate check, thing by thing: one x, one y. (1) one at a time, all ready ones equally likely. (2) at each beat each ready one goes with the same chance c.
import random
def small():
    M={0:1,1:2}; T=[(0,1)]; S=[0,1]; ids={}
    return M
def allowed(d):
    S=['x','y']; m={'x':1,'y':2}
    for _ in range(d):
        new=[(u,v) for u in S for v in S if m[u]!=m[v] and (u,v) not in m]
        for t in new: m[t]=m[t[0]]^m[t[1]]
        S+=new
    return S
A1,A2,A3=allowed(1),allowed(2),allowed(3)
def one(n,rng):
    # rejection: pick an ordered pair of things at random; accept if other and not made: this is an even choice among the ready ones
    th=['x','y']; m=[1,2]; done=set(); have={'x','y'}
    while len(th)<n+2:
        i,j=rng.randrange(len(th)),rng.randrange(len(th))
        if m[i]==m[j] or (i,j) in done: continue
        done.add((i,j)); m.append(m[i]^m[j]); t=(th[i],th[j]) if len(done)<400 or True else None
        th.append(t)
    return set(th[:0])|{t for t in th if depth_ok(t)}
def depth_ok(t,d=3):
    if isinstance(t,str): return True
    if d==0: return False
    return depth_ok(t[0],d-1) and depth_ok(t[1],d-1)
rng=random.Random(5); N=300; s=[0,0,0]; full=0; yx=0
for _ in range(N):
    H=one(2500,rng); s[0]+=len(H&set(A1)); s[1]+=len(H&set(A2)); s[2]+=len(H&set(A3)); full+=set(A2)<=H; yx+=('y','x') not in H
print('one at a time, 2500 acts, %d runs: made of the %d up to 1 deep %.2f, of the %d up to 2 deep %.2f, of the %d up to 3 deep %.2f; runs that made all 12: %d; [y,x] not made in %.3f'%(N,len(A1),s[0]/N,len(A2),s[1]/N,len(A3),s[2]/N,full,yx/N))
def lots(c,rng,target):
    m={'x':1,'y':2}; n=0
    while not all(t in m for t in target):
        n+=1; S=[t for t in m if t in target or isinstance(t,str)]
        for u in S:
            for v in S:
                if m[u]!=m[v] and (u,v) not in m and (u,v) in target and rng.random()<c: m[(u,v)]=m[u]^m[v]
        if n>100000: return None
    return n
for c in (1,0.5,0.1):
    r=[lots(c,rng,set(A3)) for _ in range(60 if c<1 else 1)]
    print('each ready one goes with chance',c,'at each beat: all 92 made in every run; beats needed: at most',max(r))
