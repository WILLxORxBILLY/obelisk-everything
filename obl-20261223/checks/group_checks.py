# Agent-written, 2026-12-24. Checks for step 28 of DERIVATION.md. Own code, no libraries, a few seconds.
# Walk with random steps on the full table of amounts of n sides. Beside it, keep only one number p+qE for each
# group and one hand for each side. After every step the table must be the one that the short record gives.
import random, itertools
random.seed(8); B=(0,1); R=random.randint
mul=lambda z,w:(z[0]*w[0]-z[1]*w[1],z[0]*w[1]+z[1]*w[0]); bar=lambda z:(z[0],-z[1])
amp=lambda z,k:(z[0],z[1],-z[0],-z[1])[k%4]
def E(f,i):
    g={}
    for k in f:
        j=list(k); j[i]^=1; g[k]=f[tuple(j)]*(1 if k[i] else -1)
    return g
def own(f,i,w):
    g={}
    for k in f:
        a=list(k);a[i]=0;b=list(k);b[i]=1; g[k]=w[k[i]]*(w[0]*f[tuple(a)]+w[1]*f[tuple(b)])
    return g
dot=lambda f,g:sum(f[k]*g[k] for k in f)
def table(n,groups,hand):
    f={}
    for k in itertools.product(B,repeat=n):
        v=1
        for G,z in groups: v*=amp(z,sum(hand[i]*k[i] for i in G))
        f[k]=v
    return f
def same(f,g):                                       # equal up to one common amount
    a=next(k for k in f if f[k]); return g[a]!=0 and all(f[k]*g[a]==g[k]*f[a] for k in f)
steps=bal=0; ok=okb=oks=True; mg=lv=ns=0
for n in (2,3,4,5,6):
    for walk in range(12):
        hand=[1]*n; groups=[([i],(R(1,4),R(-4,4))) for i in range(n)]; f=table(n,groups,hand)
        for _ in range(14):
            at=lambda i:next(g for g in groups if i in g[0]); steps+=1
            if R(0,1):
                i,j=random.sample(range(n),2); G,H=at(i),at(j); g=E(E(f,j),i); y=dot(f,g)
                if G is H: oks&=(y==-hand[i]*hand[j]*dot(f,f)); ns+=1; continue      # forced: not a step
                okb&=(y==0); mg+=1; s=random.choice((1,-1)); f={k:f[k]+s*g[k] for k in f}
                turnover=1 if s*hand[i]*hand[j]==-1 else -1
                w=H[1] if turnover==1 else bar(H[1])
                if turnover==-1:
                    for m in H[0]: hand[m]*=-1
                groups=[g for g in groups if g is not G and g is not H]+[(G[0]+H[0],mul(G[1],w))]
            else:
                i=R(0,n-1); G=at(i); w=(R(1,4),R(-4,4))
                a,b=own(f,i,w),own(f,i,(-w[1],w[0]))
                if len(G[0])>1: okb&=(dot(a,a)==dot(b,b)); lv+=1
                if random.random()<.5 or not dot(a,a): a,w=b,(-w[1],w[0])
                if not dot(a,a): a,w=own(f,i,(w[1],-w[0])),(w[1],-w[0])
                f=a; rest=[m for m in G[0] if m!=i]
                groups=[g for g in groups if g is not G]+[([i],w)]
                if rest: groups.append((rest,mul(G[1],bar(w) if hand[i]==1 else w)))
                hand[i]=1
            import math
            d=math.gcd(*f.values()); f={k:v//d for k,v in f.items()}
            groups=[(g,(lambda q:(z[0]//q,z[1]//q))(math.gcd(*z))) for g,z in groups]
            ok&=same(f,table(n,groups,hand))
print('steps',steps,'(joined',mg,', left',lv,', forced and so no step',ns,')')
print('table always the one the short record gives:',ok)
print('joining and leaving always exactly balanced:',okb)
print('meeting inside a group always forced:',oks)
