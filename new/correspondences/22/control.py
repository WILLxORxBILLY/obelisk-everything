"""Two physical placements. Common fixed-actor normalizer at the binary grade level."""
import sys,pathlib,json
sys.path.insert(0,str(pathlib.Path(__file__).resolve().parent))
from surface import *
from itertools import permutations
E=(22,41,73,134,97,146,148,104)
U=(230,217,185,118,110,157,155,103)
F=(363,235,366,249,129,144,33,399)
G=(252,380,249,366,318,303,33,399)
S=(5,48,58,64,104,252,197)
peer=(5,10,12,48,64,81,128)
def q(g,a):return sum(1+parity(row&a&((1<<i)-1))for i,row in enumerate(g) if a>>i&1)%2
def b(g,a,x):return parity(combine(a,g)&x)
def endpoints(f,a):
    v=combine(a,f)
    return v if v.bit_count()<=4 else v^1023
def act(g,a,x):return x^a*b(g,a,x)
W=[i for i in range(256) if b(E,3,i)==0]
def odd(g):return [a for a in W if a!=3 and q(g,a)]
X=odd(E);Y=odd(U)
A=sorted(set(X)&set(Y))
T={a:{256*x+y:256*act(E,a,x)+act(U,a,y) for x in X for y in Y}for a in A}
def bfs(menu,paths=False):
    D={1285:0};order=[1285];links={}
    L=[T[a]for a in menu]
    for v in order:
        for i,t in enumerate(L):
            z=t[v]
            if z in D:continue
            order.append(z);D[z]=D[v]+1
            if paths:links[z]=(v,menu[i])
    return D,links
def paths():
    D,R=bfs(S,True)
    ans={}
    for z in D:
        v=z;w=[]
        while v!=1285:
            v,t=R[v];w.append(t)
        ans[z]=w[::-1]
    return ans
def optimize():
    P=[a for a in A if all(endpoints(f,a).bit_count()==2 for f in [F,G])]
    Q=[a for a in A if all(endpoints(f,a).bit_count()==4 and combine(a,f)&384==384 for f in [F,G])]
    R=[]
    unequal={(a,c) for a,c in combinations(A,2) if b(E,a,c)!=b(U,a,c)}
    for p in combinations(P,6):
        if 5 not in p or rank(p+(3,))!=7:continue
        for m in Q:
            menu=p+(m,)
            if 5 not in menu or sum(combine(a,F)!=combine(a,G) for a in menu)!=1:continue
            if sum((min(i,j),max(i,j)) in unequal for i,j in combinations(menu,2))!=1:continue
            D,_=bfs(menu)
            assert len(D)==3969
            R.append((max(D.values()),sum(D.values()),menu))
    assert len(R)==896 and min(R)==(13,34374,S)
    print('fixed maps',len(P),len(Q),'menus',len(R),min(R),sorted(Counter(i for i,j,h in R).items()))
def main():
    assert len(W)==128 and len(A)==47 and len(X)==len(Y)==63
    for g,f in [(E,F),(U,G)]:
        assert rank(f)==8 and combine(3,f)==384 and combine(3,g)==63
        assert all(combine(a,f).bit_count()%4==2*q(g,a) for a in range(256))
        # Polarization gives all B. Also compare every pair directly.
        assert all(parity(combine(a,f)&combine(c,f))==b(g,a,c)for a in range(256)for c in range(256))
        print('bank',g[0],'endpoints',[[i for i in range(10)if endpoints(f,a)>>i&1]for a in S])
        assert sorted(endpoints(f,a).bit_count()for a in S)==[2]*6+[4]
        print('peer endpoint counts',[endpoints(f,a).bit_count()for a in peer])
        assert {x for x in W if not any(b(g,x,y)for y in W)}=={0,3}
    assert [(a,c)for a,c in combinations(S,2)if b(E,a,c)!=b(U,a,c)]==[(64,104)]
    assert len(bfs(S[:-1])[0])<3969
    for menu in (peer,S):
        D,_=bfs(menu)
        print('menu',menu,'pairs',len(D),'distances',sorted(Counter(D.values()).items()))
    Z=paths()
    assert len(Z)==3969
    for z,w in Z.items():
        for g,target in [(E,z>>8),(U,z&255)]:
            x=5
            for a in w:x=act(g,a,x)
            assert x==target
            for a in w[::-1]:x=act(g,a,x)
            assert x==5
    print('all shortest schedules replayed both ways, max example',Z[256*53+235])
    optimize()
if __name__=='__main__':main()
