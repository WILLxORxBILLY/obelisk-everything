"""Grid acquisition compiler. Never pass a graph or incidence matrix to the receiver."""
from fresh import windows,parity,witness
from itertools import product, combinations
from collections import defaultdict,Counter

def taps(V,E):
    v=lambda x,y:(x+y,4*(x-y))
    offset=min((v(*u)[0] for u in V),default=0)
    q=[(t+3,('T',i-offset,0)) for i,t in map(lambda a:v(*a),V)]
    h=2*(len(V)//2+1)
    for a,b in E:
        i,t=v(*a);j,u=v(*b)
        assert abs(i-j)==1 and abs(t-u)==4 and a in V and b in V
        q.extend([((t+u)//2,('D',min(i,j)-offset))]*h)
    events=[cmd for _,cmd in sorted(q)]
    d,inc=windows(events)
    vv={a:k for k,a in enumerate(sorted(V,key=lambda a:(v(*a)[1],v(*a)[0])))}
    assert not any(d)
    assert Counter(tuple(sorted(x)) for x in inc)==Counter({tuple(sorted((vv[a],vv[b]))):h for a,b in E})
    return h,events

def ordinary(events):
    pop={0:1}
    for e in events:
        m=1<<e[1];new=defaultdict(int)
        if e[0]=='T':
            for x,v in pop.items():
                if not (m&x):new[x]+=v
        else:
            for x,v in pop.items():
                for j in [0,m,3*m]:new[x^j]+=v
        pop=new
    return sum(pop.values())

def independent(V,E):
    return sum(not any(a in S and b in S for a,b in E)
               for k in range(len(V)+1) for S in map(set,combinations(V,k)))

def recover(n,h,answer):
    return ((1<<n)*answer)%(3**h)

def fib(n):
    a,b=0,1
    for _ in range(n):a,b=b,a+b
    return a

def expand(V,paths):
    # Input from a polynomial orthogonal grid drawing, subdivided into unit segments.
    q=2*len(V)+3
    N=4*q;side=(q+1)//2
    S={(x*N,y*N) for x,y in V}
    E=[];lengths=[]
    for path in paths:
        assert path[0] in V and path[-1] in V
        route=[tuple(a*N for a in path[0])]
        for segment,((x,y),(r,s)) in enumerate(zip(path,path[1:])):
            u,v=r-x,s-y
            assert abs(u)+abs(v)==1
            for j in range(N):
                if j==N//2 and not segment:
                    route.extend((N*x+j*u-k*v,N*y+j*v+k*u) for k in range(1,side+1))
                    route.extend((N*x+(j+1)*u-k*v,N*y+(j+1)*v+k*u) for k in range(side,0,-1))
                route.append((N*x+(j+1)*u,N*y+(j+1)*v))
        assert len(set(route))==len(route) and S.intersection(route)=={route[0],route[-1]}
        S.update(route);E.extend(zip(route,route[1:]))
        lengths.append(len(route)-1)
        assert lengths[-1]%q==1
    mod=fib(q);mul=pow(fib(q-1),sum(t//q for t in lengths),mod)
    assert mod>2**len(V)
    return S,E,lengths,mod,pow(mul,-1,mod)

def test():
    V=list(product(range(2),range(3)))
    E=[(u,v) for u,v in combinations(V,2) if sum(abs(a-b) for a,b in zip(u,v))==1]
    total=0
    for mask in range(1<<len(E)):
        A=[e for j,e in enumerate(E) if mask>>j&1]
        h,q=taps(V,A);z=ordinary(q)
        assert z&1==parity(q)==1 and witness(q)!=None
        ans=recover(len(V),h,z)
        assert ans==independent(V,A)
        total+=ans
    print('Grid 2 x 3 all',1<<len(E),'subgraphs checked. Independent-set sum',total)
    print('Full grid',h,'draws per edge,',len(q),'operations, raw',z,'recovered',ans)
    V=[(0,0),(1,0),(0,2),(1,1)]
    P=[[(0,0),(1,0)],[(1,0),(1,1)],[(1,1),(0,1),(0,2)]]
    U,G,L,m,a=expand(V,P);h,q=taps(U,G)
    # Independently count path by recurrence. This avoids expanding all path histories.
    f,g=1,0
    for i in U:f,g=f+g,f
    assert (f+g)*a%m==independent(V,[(e[0],e[-1]) for e in P])
    assert witness(q)!=None
    print('Subdivided path',L,'lengths, modulus',m,'inverse',a,'operations',len(q),'recovered',(f+g)*a%m)
if __name__=='__main__':test()
