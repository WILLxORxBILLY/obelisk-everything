"""Exact premises of the in-place group theorem. All arithmetic over bits and integers."""
from metric import *
from math import prod,factorial
from inplace import check as c
def Q(x):
    return (x.bit_count()+sum((x&((1<<i)-1)&BASE[i]).bit_count()for i in R if x>>i&1))%2
def orbit_of(v,L):
    q=[v]
    for x in q:
        for a in L:
            y=T(a,x)
            if y not in q:q.append(y)
    return set(q)
def orthogonal():
    V=range(256);charged={x for x in V if Q(x)}
    assert len(charged)==120
    assert all(Q(x^y)==Q(x)^Q(y)^B(x,y)for x in V for y in V)
    for g in BANKS.values():
        assert set(g)<=charged and orbit_of(g[0],g)==charged
    # A stabilizer orbit cannot be bigger than the set of unused charged candidates.
    base=[];span={0};sizes=[]
    for x in (2,1,4,8,64,16,128,32):
        possible={y for y in charged-span if all(B(v,y)==B(v,x)for v in base)}
        actual=orbit_of(x,[a for a in charged if all(B(v,a)==0 for v in base)])
        assert actual==possible
        sizes.append(len(possible));base.append(x);span|={x^t for t in span}
    assert len(span)==256 and prod(sizes)==348364800
    print('charged',len(charged),'stabilizer indices',sizes,'orthogonal order',prod(sizes))
    return prod(sizes)
def check():
    H=orthogonal()
    data=json.loads(Path('evidence/metric.json').read_text())
    C=Counter();sizes=[];stars=Counter()
    for row in data['grams']:
        M=tuple(row);r=len(list(maps(M,M)))
        assert factorial(8)%r==0
        mult=factorial(8)//r
        sizes.append(mult);C['N']+=mult
        assert c.rank(M,R)==8
        for i in R:
            for j in R:
                if i==j:continue
                hot=(M[i]>>j)&1
                leaf=M[i].bit_count()==1 and hot
                assert (act(M,i,j)==M)==(not hot or leaf)
                C['active']+=mult*hot
                C['fixed']+=mult*leaf
    N=C['N']
    assert C['active']%56==C['fixed']%56==0
    a=C['active']//56;f=C['fixed']//56
    assert (N,a,f,(a-f)//2)==(31671671,14635737,355665,7140036)
    print('charts',N,'rosters',N*H,'per proposal',a,'hits',N-a,'misses',f,'fixed hits',(a-f)//2,'swaps')
    # Two pure triples sharing only the opening. Seed test verifies transports at all three vertices.
    M=gram(BANKS['E']);X,Y,C,_,_=c.seed(c.E,0,1)
    p=(2,3,0,1,6,7,4,5);assert c.perm(M,p)==M
    assert len({M,X,Y,c.perm(X,p),c.perm(Y,p)})==5
    assert all(any(c.perm(X,r)[i]>>j&1==0 for r in maps(M,M))for i,j in OFFERS if M[i]>>j&1)
    assert c.E==BANKS['E'] and c.BASE==BASE
    for n,A in BANKS.items():
        for i in R:
            z=A
            for j in R:
                if i!=j:z=step(z,i,j)
            assert z==tuple(T(A[i],u)for u in A) and gram(z)==gram(A)
    p={'charts':N,'fibre':H,'rosters':str(N*H),'active':a,'fixed':f,'swaps':(a-f)//2,'multiplicities':sizes}
    print('5-point base, silent point for each generator, whole-frame loops verified')
    save('group',p)
if __name__=='__main__':check()
