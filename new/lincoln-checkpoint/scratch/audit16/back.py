# how far back do the two complete orders reach?   counter over places; oldest pair not made yet
def table(n):
    b=0
    while (b+1)**2<=n: b+=1
    k=n-b*b; return (k,b) if k<=b else (b,k-b-1)
it=[1,2]; far=[]
for n in range(20000):
    a,b=table(n)
    if it[a]!=it[b]: far.append((len(it),len(it)-min(a,b))); it.append(it[a]^it[b])
for i in (10,100,1000,10000): print('counter: things made',i,'| furthest reach so far',max(d for l,d in far if l<=i+2))
