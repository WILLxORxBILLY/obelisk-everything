"""Exact count and mass for tap segments incident with at most two draws."""
from collections import defaultdict
from itertools import product
from random import Random

def solve(events,weights):
    # A unary interaction [1, 0] pins a new free end to character zero.
    wanted=defaultdict(int);arcs=defaultdict(list);unary=[];constraints=0
    for t,e in enumerate(events):
        if e[0]=='tap':
            constraints+=1
            k,r=e[1:]
            unary.append((1,(-1)**(r^wanted[k])))
            wanted[k]=r
    # Build tap windows in reverse. The integer ids count taps in forward order.
    last={};p=constraints;d=len(weights)
    for e in reversed(events):
        if e[0]=='tap':
            p-=1;last[e[1]]=p
            continue
        d-=1
        a,b,c=weights[d]
        ends=[]
        for k in [e[1],e[1]+1]:
            if k not in last:
                ends.append(len(unary));unary.append((1,0))
            else:ends.append(last[k])
        u,v=ends
        M=(a+b+c,a+b-c,a-b-c,a-b+c)
        K=(M[0],M[2],M[1],M[3])
        arcs[u].append((v,d,M));arcs[v].append((u,d,K))
    assert p==0 and d==0
    if any(len(es)>2 for es in arcs.values()):raise ValueError('degree')
    ans=1;seen=set()
    for root in sorted(range(len(unary)),key=lambda i:len(arcs[i])):
        if root in seen:continue
        i=root;prev=None
        L=[unary[i][0],0,0,unary[i][1]]
        while True:
            seen.add(i)
            v=next((x for x in arcs[i] if x[1]!=prev),None)
            if v is None:
                ans*=sum(L)
                break
            j,prev,M=v
            L=[L[2*x]*M[y]+L[2*x+1]*M[2+y] for x in range(2) for y in range(2)]
            if j==root:
                ans*=L[0]+L[3]
                break
            i=j
            L=[x*unary[i][h%2] for h,x in enumerate(L)]
    assert ans>=0 and ans%(1<<constraints)==0
    return ans>>constraints

def brute(seq,weights):
    ans=0
    for js in product(range(3),repeat=len(weights)):
        word=i=0;mass=1
        for e in seq:
            if e[0]=='tap':
                if ((word>>e[1])&1)!=e[2]:break
            else:
                mass*=weights[i][js[i]];word^=(0,1,3)[js[i]]<<e[1]
                i+=1
        else:ans+=mass
    return ans

def main():
    rng=Random(31)
    ok=bad=0
    for _ in range(400):
        seq=[];weights=[]
        for j in range(9):
            if rng.randrange(2) and len(weights)<6:
                seq.append(('draw',rng.randrange(3),None))
                weights.append(tuple(rng.randrange(4) for _ in range(3)))
            else:seq.append(('tap',rng.randrange(4),rng.randrange(2)))
        try:v=solve(seq,weights)
        except ValueError:bad+=1;continue
        assert v==brute(seq,weights)
        ww=[(1,1,1)]*len(weights)
        assert solve(seq,ww)==brute(seq,ww)
        ok+=1
    print('Degree-two exact cases',ok,'outside class',bad)
    for a,b in product(range(2),repeat=2):
        seq=[('draw',0,None)]*2+[('tap',0,a),('tap',1,b)]
        w=[(1,0,3),(2,5,1)]
        assert solve(seq,w)==brute(seq,w)
    print('Parallel two-cycles passed')
if __name__=='__main__':main()
