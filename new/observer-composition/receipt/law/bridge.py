"""A single extra mixed seed suffices on the actual standard law with live F18."""
from check import *
six=[(57,58),(42,63),(38,39),(38,46),(41,55),(43,61),(32,54),(41,48),(45,46),(39,57),(41,43),(45,55)]
def closure(n,extra):
    B=form(n,standard(n))
    bank=list(axes(n))+extra
    path=[]
    for x in bank:
        for y in bank:
            if x^y not in bank and B(x,y):
                bank.append(x^y)
                path.append((x,y,x^y))
    return bank,path
def cert(n):
    t=n//2
    if t%2==0:return pairs(n)
    if t==1:return []
    Q=six.copy()
    piv=[(2,33),(4,9),(8,36),(21,36),(37,6),(46,15)]
    assert span_rank(x for x,y in piv)==6
    W={0}
    for a,b in six:W|={wedge(6,a,b)^z for z in W}
    for a,b in piv+[(5,18)]:
        assert form(6,standard(6))(a,b) and wedge(6,a,b) in W
    for i in range(6,n):
        for a,b in piv:Q.append((a,b^(1<<i)))
        for j in range(6,i-i%2):Q.append((5^(1<<i),18^(1<<j)))
    return Q
o={}
for n in [4,6,8,10]:
    h=standard(n)
    B=form(n,h)
    s=sum(axes(n)[::2])
    V0,_=closure(n,[])
    V,W=closure(n,[s])
    assert len(V0)==3*(n//2)
    assert len(V)==((1<<n)-1 if n%4==0 else sum(sum(bool(x>>i&3) for i in range(0,n,2))%2 for x in range(1<<n)))
    C=cert(n)
    assert all(x in V and y in V and B(x,y) for x,y in C)
    assert len(C)==span_rank(wedge(n,x,y) for x,y in C)==n*(n-2)//2
    if n<=6:
        def size(pairs):return reduce(lambda u,p:u&bitset(n,wedge(n,*p)),pairs,nd(n)).bit_count()
        assert size(C)==1
        u=size([p for p in combinations(V0,2) if B(*p)])
        assert u>1
        # Reusable witnesses for just the required operands
        need=set(x for pair in C for x in pair);used=[]
        for x,y,z in reversed(W):
            if z in need:used.append([x,y,z]);need.update([x,y])
        o[n]=dict(seed=s,unrepaired=u,names=V,steps=used[::-1],cert=C)
    print('seed',n,s,'closure',len(V),'positive',len(C))
(P/'seed.json').write_text(json.dumps(o,indent=2)+'\n')
