# order of one pair of beats by odd and even, against the Coxeter number h; w = -1 when the longest element is -1
def order(n,links,signed=False):
    N=[[0]*n for _ in range(n)]
    for a,b in links: N[a][b]=N[b][a]=1
    c=[None]*n; c[0]=0; st=[0]
    while st:
        a=st.pop()
        for b in range(n):
            if N[a][b] and c[b] is None: c[b]=1-c[a]; st.append(b)
    def two(v):
        v=list(v)
        for k in (0,1):
            w=v[:]
            for a in range(n):
                if c[a]==k:
                    s=sum(v[b] for b in range(n) if N[a][b]); w[a]=s-v[a] if signed else (s+v[a])%2
            v=w
        return v
    I=[[int(i==j) for j in range(n)] for i in range(n)]; cur=I; t=0; minus=False
    while True:
        cur=[two(v) for v in cur]; t+=1
        if signed and cur==[[-x for x in r] for r in I]: minus=True
        if cur==I: return t,minus
        assert t<200
A=lambda n:[(i,i+1) for i in range(n-1)]; Dn=lambda n:A(n-1)+[(n-3,n-1)]; E=lambda n:A(n-1)+[(2,n-1)]
for name,n,l in [('A%d'%n,n,A(n)) for n in range(1,10)]+[('D%d'%n,n,Dn(n)) for n in range(4,11)]+[('E%d'%n,n,E(n)) for n in (6,7,8)]:
    h,m=order(n,l,True); k,_=order(n,l); assert k==(h//2 if m else h); print(name,'h',h,'minus',m,'odd/even',k)
