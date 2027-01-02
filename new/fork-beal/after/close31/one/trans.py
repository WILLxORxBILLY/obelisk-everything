"""Check every actual six-cell shift, all hyperplane cases and a retained trigger."""
from itertools import product
G=[0,1,2,4,8,15]
V=range(16)
def D(u):return (u.bit_count()//2)&1
def B(x,y):return D(x)^D(y)^D(x^y)
def d(x):return D(x)^int(x!=0)
def dot(x,y):return (x&y).bit_count()%2
assert [u for u in V if D(u)==0]==G
assert {x^y for x,y in product(G,G)}==set(V)
assert all(d(x^y)==((x==0)^(y==0)) for x,y in product(G,G))
hits=[]
for m,t,e in product(range(1,16),V,range(2)):
    table=[d(u)^d(u^t) for u in V if dot(m,u)==e]
    assert len(table)==8
    if t:
        forced=len(set(table))==1
        assert forced==(e and all(B(t,u)==dot(m,u) for u in V))
        if forced:
            g=lambda u:u^(dot(m,u)*t)
            assert all(B(x,y)==B(g(x),g(y)) for x,y in product(V,V))
            image={g(x) for x in G}
            assert sum({x^a for x in image}==set(G) for a in V)==1
            hits.append([m,t,e])
assert len(hits)==15
print("Hyperplane tests 480, constant nonzero joint shifts",hits)
# Four independent roles. Test every raw displacement for each rank-two paired
# symbol L, including both possibilities at the singleton triple.
n=0
for m,a in product(range(1,16),repeat=2):
    if m==a:continue
    tab={}
    for s,x,y in product(range(4),G,G):
        for k in ([0] if s else [0,1]):
            key=s*64+(x^y)*4+dot(m,x)*2+(dot(a,x)^k)
            value=int(s==3)^(x==0)^(y==0)
            assert tab.setdefault(key,value)==value
    dirs={b for b in range(1,256) if len({tab[x]^tab[x^b] for x in tab if x^b in tab})==1}
    t=next(t for t in range(1,16) if all(B(t,x)==dot(m,x) for x in V))
    assert dirs=={1,2,3,4*t+2,4*t+3},(m,a,dirs)
    n+=1
print(n,"rank-two paired symbol maps, each with exactly five constant-difference directions")
