# All starts of two to six items with any net of others. All that is ever made (by meanings). How many parts hang together, before and after? Does any thing see anything of another part? And if silent ones made too?
import itertools
def parts(X,f):
    X=list(X); left=set(X); n=0
    while left:
        q=[left.pop()]; n+=1
        while q:
            a=q.pop()
            for b in [b for b in left if f(a,b)]: left.discard(b); q.append(b)
    return n
tot=ch=saw=0; loud={}
for n in range(2,7):
    E=list(itertools.combinations(range(n),2))
    for r in range(1<<len(E)):
        A=[0]*n
        for i,(a,b) in enumerate(E):
            if r>>i&1: A[a]|=1<<b; A[b]|=1<<a
        row=[0]*(1<<n)
        for v in range(1,1<<n): row[v]=row[v&(v-1)]^A[(v&-v).bit_length()-1]
        f=lambda a,b: bin(row[a]&b).count('1')&1
        S=[1<<i for i in range(n)]; X=list(S); In=set(X)
        for a in X:
            for b in X:
                if f(a,b) and a^b not in In: In.add(a^b); X.append(a^b)
        p=parts(S,f); q=parts(X,f); tot+=1; ch+=p!=q
        # if silent ones made too, all sums would be there. Count only parts that have others in them
        Y=[v for v in range(1,1<<n)]; big=lambda X: parts([v for v in X if any(f(v,w) for w in X)],f)
        k=(big(S),big(Y)); loud[k]=loud.get(k,0)+1
print('starts',tot,'| number of parts changed by what is made:',ch)
print('parts with others in them: before -> after, if silent ones made too:',{('%d -> %d'%k):v for k,v in sorted(loud.items())})
