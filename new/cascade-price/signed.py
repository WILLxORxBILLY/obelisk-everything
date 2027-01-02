"""Both signed lift conventions on the path extracted from the ten cases."""
from machine import *
from itertools import product
from collections import deque
I=(1,2,3,4,5)
def step(s,i,j,mode=1):
    # R_(ij): e_i -> -e_j, e_j -> e_i. mode=-1 chooses inverse, 0 unsigned.
    def f(k):
        v=abs(k)
        w=(-j if mode==1 else j) if v==i else (-i if mode==-1 else i)if v==j else v
        return w if k>0 else -w
    return tuple(map(f,s))
def inverse(w):
    # inverse as three positive turns even on a negative actor
    return [z for z in reversed(w)for _ in range(3)]
def action(w,x,sgn=1,mode=1):
    r=I
    for a in w:
        i,j=edges[a or x]
        r=step(r,i+1,j+1,mode*(sgn if a==0 else 1))
    return r
def tri(p):
    return tuple((1 if u*v>0 else -1)*(1 if abs(u)<abs(v)else -1)*((1<<(max(abs(u),abs(v))-1))-(1<<(min(abs(u),abs(v))-1)))for u,v in [(p[0],p[1]),(p[1],p[2]),(p[0],p[2])])
def experiment():
    group={I};q=[I]
    for p in q:
        for i in range(1,5):
            u=step(p,i,i+1)
            if u not in group:group.add(u);q.append(u)
    returns={tri(p)for p in q if {abs(v)for v in p[:3]}=={1,2,3}}
    assert len(q)==1920 and len(returns)==24
    assert all((2,1,3)!=r for r in returns)
    # P is the positive 123 cycle. First do R, W, R^-1, W. Then repeat.
    rot=[2,1]
    h=(rot+inc+inverse(rot)+inc)*2
    goal=(2,3,1,4,5)
    assert all(tuple(map(abs,action(inc,x)))==(goal if x==1 else I)for x in (1,2,3))
    # Gauge by a constant pair of reflections on two triangle vertices, using only path actors
    gauges=[[],[1,1],[2,2],[1,1,2,2]]
    def test(w):
        return all(action(w,x,s,m)==(goal if x==1 else I)for s,m,x in product([-1,1],[1,0],[1,2,3]))
    gauge=next(g for g in gauges if test(g+h+g))
    clean=gauge+h+gauge
    assert test(clean)
    general=clean
    clean=list(map(int,Path("evidence/shortest.txt").read_text().splitlines()[-1].split(",")))
    assert len(clean)==28 and test(clean)
    for x in (1,2,3):
        for s in (-1,1):
            assert tri(action(clean,x,s))==((2,-3,-1)if x==1 else (1,2,3))
    print('Signed path group',len(q),'plane return',len(returns),'clean cycle turns',len(clean),'gauge',gauge)
    print('Rotated edge signs for ascending basis',tri(goal))
    emit('signed',dict(word=clean,general=general,gauge=gauge,rows=[dict(x=x,sign=s,base=action(inc,x,s),clean=action(clean,x,s),flip=action(flip,x,s),canonical=action(flip,x,s,0))for x,s in product([1,2,3],[-1,1])]))
if __name__=='__main__':experiment()
