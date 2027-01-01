"""Shortest fixed words. Bidirectional search *on transformations of the test set*."""
from compiler import normal,reverse
from itertools import permutations
from collections import Counter
def name(p):return 'ALR'[p[0]]+'ALR'[p[1]]+('-'if p[2]else '+')
def word(s):return [('ALR'.index(t[0]),'ALR'.index(t[1]),int(t[2]=='-'))for t in s.split()]
held=word('AR+ RL+ AL+ RL- LR- AL- LR+ AL+')
star=word('AL- RA+ AL+ RA- LA- AR+ LA+ AL+')
forward=word('AL+ RL+ AL+ LR+ RL+ LR+ RL+ AR+ LR+ AL+ AL+ AL+')
installed=word('AR+ RL+ AL+ LR+ RL+ LR+ RL+ AL+ LR+ AL+')
modes={'grades':7,'gate':0,'involutive source':119,'general':127}
maps=[normal(3,c) for c in (2,4,6)]
def apply(s,p,mask):
    t=[]
    for i,(_,_,turn) in enumerate(maps):
        v=list(s[i*3:i*3+3]);turn(v,*p)
        if mask:t.extend(x&mask for x in v)
        elif i==0:t.extend(x&87 for x in v) # A square zero, R inactive
        elif i==1:t.extend(x&103 for x in v) # L inactive
        else:t.extend((x&87)^(80 if x&32 else 0)for x in v) # R square is 1 + L square
    return tuple(t)
def search(ops,mask,limit=12):
    s=(1,2,4)*3
    t=apply(apply(s,(0,1,0),mask),(0,2,0),mask)[:6]+s[6:]
    for w in [held,star,forward]+([installed]if mask!=127 else []):
        z=s
        for p in w:z=apply(z,p,mask)
        assert z==t
    F={s:()};G={t:()};U=[s];V=[t]
    for k in range(limit):
        out=[]
        for z in (V if k%2 else U):
            for a,b,v in ops:
                p=(a,b,v)
                if k%2:
                    y=apply(z,(a,b,1-v),mask)
                    if y in G:continue
                    G[y]=(p,)+G[z]
                else:
                    y=apply(z,p,mask)
                    if y in F:continue
                    F[y]=F[z]+(p,)
                if y in F and y in G:
                    w=F[y]+G[y]
                    return len(w),' '.join(map(name,w))
                out.append(y)
        if not out:return None,'exhausted'
        if k%2:V=out
        else:U=out
    return None,'depth limit'
def audit():
    for mode,mask in modes.items():
        for kind in ['held','star','all']:
            for dirs in [1,2]:
                ops=[(i,j,k)for i,j in permutations(range(3),2)for k in range(dirs)
                     if kind=='all' or (kind=='held'and j!=0) or (kind=='star'and i*j==0)]
                n,s=search(ops,mask)
                assert n==(8 if dirs==2 or mask==7 else 10 if mask in (0,119) and kind!='star' else 12)
                print(mode,kind,('forward','inverse allowed')[dirs-1],n,s)
    for pair in [(0,1),(0,2),(1,2),(2,1)]:
        edges=[e for e in ((0,1),(0,2),(1,2),(2,1))if e!=pair]
        n,s=search([(a,b,k)for a,b in edges for k in range(2)],7,100)
        assert not n and s=='exhausted'
        print('held actor minus',pair,'impossible by exhaustion')
if __name__=='__main__':audit()
