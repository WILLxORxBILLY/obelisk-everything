"""All-zero targets, simple, at most three draws per segment. Nonadaptive interpolation controls."""
from collections import defaultdict,Counter
from math import prod
from fractions import Fraction
from count import chron,product

def mix(grid,v,z):
    # Grid maps coarse unit edges to a class number or None. One marked step per formal edge.
    assert v>=2
    events=defaultdict(list);verts=set();extras=0
    for (a,b),kind in grid.items():
        if a[0]-a[1]>b[0]-b[1]:a,b=b,a
        dx,dy=b[0]-a[0],b[1]-a[1]
        assert abs(dx)+abs(dy)==1 and dx-dy==1
        x,y=a[0]*2*v,a[1]*2*v
        verts.add((x,y))
        for j in range(2*v):
            u,w=x+dx,y+dy
            first=(x+y<u+w)
            t=2*min(x+y,u+w)+1
            if j==v-1 and kind is not None:
                k=z[kind]; extras+=2*k
            else:k=0
            events[t].append((x-y,k,first))
            x,y=u,w;verts.add((x,y))
    lo=min(x-y for x,y in verts)
    taps=defaultdict(list)
    for x,y in verts:taps[2*(x+y)+2].append(x-y)
    seq=[]
    for t in sorted(events.keys()|taps.keys()):
        for site,k,first in events[t]:
            for j in range(2*k+1):
                seq.append(('draw',site-lo,None))
                if j!=2*k:seq.append(('tap',site-lo+int((j%2==0)!=first),0))
        for s in sorted(taps[t]):seq.append(('tap',s-lo,0))
    # Check the attained interface. Segment names are site and number of preceding taps.
    degree=Counter();seen=set();age=Counter()
    for op,s,b in seq:
        if op=='tap':
            assert not b
            age[s]+=1
        else:
            x=(s,age[s]);y=(s+1,age[s+1])
            assert (x,y) not in seen
            seen.add((x,y));degree[x]+=1;degree[y]+=1
    assert max(degree.values())<=3 and all(age[x]>a for x,a in degree)
    n=sum(age.values())
    assert n==len(verts)+extras
    return seq,n

def weights(xs,a,b):
    return [prod(Fraction(a-b*y,x-y) for y in xs if x!=y) for x in xs]

def interpolation(grid):
    sizes=Counter(i for i in grid.values() if i is not None)
    p=len(grid);nodes=list(range(2,2*p+3))
    ws=weights(nodes,0,1);coeff=[];den=[]
    for c,(a,b) in enumerate([(1,0),(2,1),(-13,3),(-1,1)]):
        A,B=1,0;xs=[];qs=[]
        for z in range(1,sizes[c]+2):
            A,B=3*A+5*B,A+3*B
            xs.append(Fraction(A,B))
            qs.append((B*(1<<z))**sizes[c])
        coeff.append(weights(xs,a,b));den.append(qs)
    ans=0;nc=0;peak=0;largest=0
    for js in product(*(range(sizes[c]+1) for c in range(4))):
        cur=0
        for v,weight in zip(nodes,ws):
            seq,n=mix(grid,v,[1+j for j in js])
            total,states=chron(seq)
            cur+=weight*Fraction(total<<n,1<<(2*v*p))
            peak=max(states,peak);largest=max(len(seq),largest)
            nc+=1
        ans+=cur*prod(Fraction(coeff[c][j],den[c][j]) for c,j in enumerate(js))
    print('Calls',nc,'peak bins',peak,'largest program',largest,'formal contraction',ans)
    return ans

def main():
    # All four classes on one degree-three tree. Include both spatial signs and time directions.
    for dy in (1,-1):
        grid={((0,0),(-1,0)):2,((0,0),(1,0)):1,((1,0),(2,0)):2,
              ((0,0),(0,dy)):0,((0,dy),(0,2*dy)):3}
        assert interpolation(grid)==128
    # Include additional unmarked wire unit edges to check the equality limit.
    assert interpolation({((0,0),(1,0)):1,((1,0),(1,1)):None})==6
if __name__=='__main__':main()
