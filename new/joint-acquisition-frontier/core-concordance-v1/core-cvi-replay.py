from itertools import combinations
from fractions import Fraction

def rank(xs):
    p={}
    for x in xs:
        while x:
            i=x.bit_length()-1
            if i not in p:p[i]=x;break
            x^=p[i]
    return len(p)
def run(m,arf):
    n=2*m;N=1<<n
    def B(x,y):return sum((((x>>(2*i))&1)*((y>>(2*i+1))&1))^(((x>>(2*i+1))&1)*((y>>(2*i))&1)) for i in range(m))&1
    def Q(x):return (sum(((x>>(2*i))&1)*((x>>(2*i+1))&1) for i in range(m))^(((x&1)^((x>>1)&1)) if arf else 0))&1
    def eta(x,y):return (sum(((x>>(2*i))&1)*((y>>(2*i+1))&1) for i in range(m))^(arf*(x&y&3).bit_count()))&1
    V=[x for x in range(1,N) if not Q(x)];idx={x:i for i,x in enumerate(V)}
    rows=[];b=[];L=set()
    for x,y in combinations(V,2):
        if not B(x,y):L.add(tuple(sorted([x,y,x^y])))
    forms=[];pairs=list(combinations(range(n),2))
    lines={}
    for x,y,z in sorted(L):
        rows.append((1<<idx[x])^(1<<idx[y])^(1<<idx[z]));b.append(eta(x,y));lines[(x,y,z)]=eta(x,y)
        forms.append(sum(((((x>>i)&1)*((y>>j)&1))^(((x>>j)&1)*((y>>i)&1)))<<k for k,(i,j) in enumerate(pairs)))
    assert rank(rows)==len(V)-n and rank(forms)==len(pairs)-1
    assert rank([a|(v<<len(V)) for a,v in zip(rows,b)])==rank(rows)+1
    checks=0
    for x,y in combinations(V,2):
        if not B(x,y):continue
        perp=[u for u in V if not B(x,u) and not B(y,u)]
        u,v=next((u,v) for u,v in combinations(perp,2) if B(u,v))
        grid=[[x,u,x^u],[v,y,y^v],[x^v,y^u,x^y^u^v]]
        assert len(set(sum(grid,[])))==9 and all(Q(z)==0 for z in sum(grid,[]))
        vals=[lines[tuple(sorted(row))] for row in grid]+[lines[tuple(sorted(col))] for col in zip(*grid)]
        assert sum(vals)%2==1
        checks+=1
    print('rank',n,'Arf',arf,'variables',len(V),'equations',len(rows),'forced anticommuting pairs',checks)
for m,a in [(2,0),(3,0),(3,1),(4,0),(4,1)]:run(m,a)
# Compressed certificate using six singular basis variables in rank6 Arf1.
def B(x,y):return sum((((x>>(2*i))&1)*((y>>(2*i+1))&1))^(((x>>(2*i+1))&1)*((y>>(2*i))&1)) for i in range(3))&1
def Q(x):return (sum(((x>>(2*i))&1)*((x>>(2*i+1))&1) for i in range(3))^(x&3).bit_count())&1
basis=[4,8,13,14,16,32];assert all(not Q(x) for x in basis) and rank(basis)==6
L=set()
for x,y in combinations(basis[:4],2):
    u,v=16,32
    grid=[[x,u,x^u],[v,y,y^v],[x^v,y^u,x^y^u^v]]
    L|={tuple(sorted(row)) for row in grid}|{tuple(sorted(col)) for col in zip(*grid)}
for x,y in combinations(basis,2):
    if not B(x,y):L.add(tuple(sorted([x,y,x^y])))
print('compressed rank6 Arf1',len(set(sum([list(x) for x in L],[]))),len(L))
