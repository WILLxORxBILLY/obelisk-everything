# Native words and sum-lifts on Origin's real squares. Exact whole numbers.
import sys; sys.path.insert(0,'.')
from real import form
from itertools import product
SRC=sys.argv[1]
def mono(M):                      # words in generators with comparison matrix M: g_i g_j = (-1)^M[i][j] g_j g_i, each squares to +1
    n=len(M)
    def mul(a,b):                 # (sign, set as bits)
        s=0
        for j in range(n):
            if b>>j&1: s^=sum(M[i][j] for i in range(j+1,n) if a>>i&1)&1
        return s,a^b
    def prod(p,q):
        r={}
        for a,c in p.items():
            for b,d in q.items():
                s,k=mul(a,b); r[k]=r.get(k,0)+(-c*d if s else c*d)
        return {k:v for k,v in r.items() if v}
    return prod
# 1. the two orders, as native single words x, a, v
for n,x,a,v in ((8,7,32,64),(6,7,32,16)):
    B,_,_=form(n); M=[[B(p,q) for q in (x,a,v)] for p in (x,a,v)]; P=mono(M); X,A,V={1:1},{2:1},{4:1}
    o1=P(P(X,A),V); o2=P(P(X,V),A); L=X
    for g in (A,V,A,V): L=P(L,g)
    print('rank',n,'| both orders allowed',B(x,a)&B(x^a,v),B(x,v)&B(x^v,a),'| native words equal',o1==o2,'| after a lap',L,'= +x')
# 2. the sum-lifts of Origin 62 on rank eight: G = (3,35,4,68)
B,_,_=form(8); G=(3,35,4,68); M=[[B(p,q) for q in G] for p in G]; print('star matrix',M,'| sums',G[0]^G[1],G[2]^G[3])
P=mono(M); U={1:1,2:1}; V={4:1,8:1}; W={1:-1,2:-1}
lap=P(P(P(U,V),U),V); lap2=P(P(P(U,V),W),V)
print('lifts: U V U V =',{k:c/4 for k,c in lap.items()},'| same with both parents of one U negated',{k:c/4 for k,c in lap2.items()})
# 3. the sixteen patterns: when is UV a fixed multiple of VU, for sum-lifts; and for the native products x+y, z+w
cnt={}
for m in product((0,1),repeat=4):
    M=[[0,1,m[0],m[1]],[1,0,m[2],m[3]],[m[0],m[2],0,1],[m[1],m[3],1,0]]; P=mono(M)
    f=lambda p,q:(lambda a,b: 1 if a==b else -1 if a=={k:-c for k,c in b.items()} else None)(P(p,q),P(q,p))
    key=('sum-lifts',f(U,V),'native products',f(P({1:1},{2:1}),P({4:1},{8:1}))); cnt[key]=cnt.get(key,0)+1
print(cnt)
