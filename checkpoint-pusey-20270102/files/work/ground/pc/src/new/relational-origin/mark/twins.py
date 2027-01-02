"""All effective pairs. Saturate pairs of live registers under the two actual rival words."""
from fibres import *
from route import bank
from resident import inv
def experiment(n):
    J,E,U=bank(n);a=(1<<n)-1;V=range(a+1)
    L=[apply(J,x)for x in V]
    b=[bytes(dot(l,y)for y in V)for l in L]
    m=[[bytes(product(F,l,h)for h in L)for l in L] for F in [E,U]]
    def seed(x):return x|(x<<n)
    def solve(X):
        # Maintain a common basis in V x V, linear closure by reduction.
        Q=list(map(seed,X));D={}
        while Q:
            w=Q.pop()
            while w and (i:=w.bit_length()) in D:w^=D[i]
            if not w:continue
            x,y=w&a,w>>n
            D[i]=w
            for z in D.values():
                v,t=z&a,z>>n
                if b[x][v]!=b[y][t]:return 1
                Q.append(m[0][x][v]|(m[1][y][t]<<n))
        return 0
    def first(x,y):
        e,u=m[0][x][y],m[1][x][y]
        assert b[x][e]==b[x][u] and b[y][e]==b[y][u]
        assert (b[L[x]][e]^b[L[x]][u])==(rank([15,L[x]&15,L[y]&15,L[L[x]]&15])==4)
        return (b[L[x]][e]^b[L[x]][u])+2*(b[L[y]][e]^b[L[y]][u])
    def feedback(x,y):
        basis={}
        for w in (x,y):
            while True:
                u=w
                while u and (i:=u.bit_length()) in basis:u^=basis[i]
                if not u:break
                basis[i]=u
                w=L[w]
        return rank([15,*[L[w]&15 for w in basis.values()]])==4
    census=Counter();common=Counter();examples={};deck=[]
    for x in V:
        for y in V:
            if not b[x][y]:continue
            d=first(x,y)
            f=feedback(x,y)
            live=solve([x,y])
            assert (not d or f) and (not f or live)
            typ='direct' if d else 'linear' if f else 'nested' if live else 'blind'
            census[typ]+=1
            if x^y in E[4:]:common[typ]+=1
            examples.setdefault(typ,(x,y))
            deck.append([x,y,d,['blind','nested','linear','direct'].index(typ)])
    assert sum(census.values())==a*(a+1)//2
    single=[sum(solve([x]) for x in V if x),sum(feedback(x,0)for x in V if x)]
    print(n,'all effective endpoint pairs',dict(census),'common elementary actor',dict(common),'first',examples,'single (all, linear)',single)
    x,y=7,39
    assert b[x][y] and x^y in E[4:]
    W=[]
    for F,M in zip([E,U],m):
        t=M[x][y]
        W.append([L[x],t,b[L[x]][t]])
        assert M[x][x]==L[x]
    assert [w[2]for w in W]==[1,0]
    print(n,'anchor 7 -> 39, pooled S, C, decision',W,'rank(I+D)',rank([i^j for i,j in zip(E,inv(J))]))
    return dict(J=J,E=E,U=U,census=census,common=common,single=single,deck=deck)
if __name__=='__main__':
    save('twins.json',json.dumps({n:experiment(n)for n in (6,8)},separators=(',',':'))+'\n')
