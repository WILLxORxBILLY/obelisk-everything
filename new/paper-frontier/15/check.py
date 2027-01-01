"""Independent shortest-path audit on the small grade groups, never used for the bounds."""
from pathlib import Path
import sys
sys.path.insert(0,str(Path.cwd()))
from group import *
def shorten(Q,S):
    unit=tuple(2*i for i in range(len(Q)))
    def grade(x):return tuple(i>>1 for i in x)
    todo=[(unit,0)]
    d={grade(unit):(unit,0)}
    costs={}
    for u,depth in todo:
        for s in S:
            v=times(u,s);key=grade(v)
            if key not in d:
                d[key]=v,depth+1
                todo.append(d[key])
            else:
                w,j=d[key]
                z=sum(((a^b)&1)<<i for i,(a,b) in enumerate(zip(w,v)))
                if z:costs[z]=min(costs.get(z,10**8),depth+j+1)
    B={};L=[]
    for z in sorted(costs,key=costs.get):
        if take(B,z):L.append(costs[z])
    return L
def tests():
    from trees import profile
    alltrees={}
    for n in range(4,8):
        types={}
        # All rooted increasing trees cover every finite tree. Deduplicate by rooted codes.
        for par in product(*(range(i) for i in range(1,n))):
            E=[(p,i+1) for i,p in enumerate(par)]
            def key(i,p):return '('+''.join(sorted(key(a+b-i,i) for a,b in E if i in (a,b) and a+b-i!=p))+')'
            types[min(key(i,-1) for i in range(n))]=E
        for E in types.values():
            G=line(E);t=profile(E)
            for p in range(2,n//2+1):
                H=sum(((a<p)^(b<p))<<i for i,(a,b) in enumerate(E))
                got=shorten(*generators(G,H));expected=[t['rows'][i][0] for i in t['layers'][p]]
                assert got==expected,(E,p,got,expected)
        alltrees[n]=len(types)
    circles={}
    for n in (3,5):
        G=graph(n,[(i,(i+1)%n) for i in range(n)])
        for h in (1,3,5):
            got=shorten(*generators(G,h))
            assert got==([4*n-4]*(n-1) if h!=1 else [])
            circles[str((n,h))]=got
    return dict(trees=alltrees,circles=circles)
if __name__=='__main__':print(json.dumps(tests(),indent=1))
