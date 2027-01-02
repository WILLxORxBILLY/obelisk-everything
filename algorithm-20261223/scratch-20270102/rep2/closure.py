import itertools
F=lambda x,y:((2*x-y)%3,x)
def act(word,t):
    t=list(t)
    for c in word:
        i=0 if c=='l' else 1
        t[i],t[i+1]=F(t[i],t[i+1])
    return tuple(t)
seed=(0,0,1)                                   # (a,a,b)
after=act('lrr',seed); tri=len(set(after))==3
# the six candidate two-place laws on distinct active inputs; only (z,x) completes the triangle from (a,a,b) via l r r
def law(k):
    def f(x,y):
        if x==y: return (x,y)
        z=3-x-y
        return [(x,y),(y,x),(x,z),(z,y),(y,z),(z,x)][k]
    return f
def act_law(f,word,t):
    t=list(t)
    for c in word:
        i=0 if c=='l' else 1
        t[i],t[i+1]=f(t[i],t[i+1])
    return tuple(t)
completing=[k for k in range(6) if len(set(act_law(law(k),'lrr',seed)))==3]
# matrices on (u,v) row vectors, u=x-y, v=y-z
def mat(word):
    cols=[]
    for e in ((1,0),(0,1)):
        # pick a triple with k=0: x=k+v, y=k-u+v, z=k-u
        u,v=e; t=(v%3,(-u+v)%3,(-u)%3); s=act(word,t)
        cols.append(((s[0]-s[1])%3,(s[1]-s[2])%3))
    return tuple(cols)                          # rows: image of e1, e2 (row-vector convention)
mul=lambda A,B:tuple(tuple(sum(A[i][k]*B[k][j] for k in range(2))%3 for j in range(2)) for i in range(2))
I=((1,0),(0,1)); mI=((2,0),(0,2))
Ml,Mr=mat('l'),mat('r')
G={I}; fr=[I]
while fr:
    g=fr.pop()
    for h in (Ml,Mr):
        n=mul(g,h)
        if n not in G: G.add(n); fr.append(n)
MP,MQ,MPQ=mat('lrr'),mat('rrl'),mat('lrrrrl')
Qgrp={I,mI,MP,mul(MP,mI),MQ,mul(MQ,mI),MPQ,mul(MPQ,mI)}
closed=all(mul(a,b) in Qgrp for a in Qgrp for b in Qgrp)
sq=all(mul(M,M)==mI for M in (MP,MQ,MPQ)); anti=mat('rrllrr')==mul(MPQ,mI)
# closing colorings: fixed points of the word on all 27 triples
words={'identity':'','P':'lrr','Q':'rrl','PQ':'lrrrrl','PP':'lrrlrr','QP':'rrllrr','PPP':'lrr'*3,'QQQ':'rrl'*3}
C={k:sum(act(w,t)==t for t in itertools.product(range(3),repeat=3)) for k,w in words.items()}
print("seed (a,a,b) after l r r is a triangle:",tri,"| completing laws among six:",completing,"(index 5 = (z,x), F)")
print("M_l",Ml,"M_r",Mr,"| (lr)^3 = -I:",mat('lr'*3)==mI,"lrl = rlr:",mat('lrl')==mat('rlr'),"| group order",len(G))
print("M_P",MP,"M_Q",MQ,"M_PQ",MPQ,"| squares -I:",sq,"QP = -PQ:",anti,"| quaternion subgroup of 8 closed:",closed and len(Qgrp)==8)
print("closing colorings C(w):",C)
