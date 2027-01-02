# Six items: of the starts where no one thing means the whole, how many need three silent things (two are not enough)?
import itertools
n=6; E=list(itertools.combinations(range(n),2)); no=need3=0; ex=[]
for r in range(1,1<<len(E)):
    A=[0]*n
    for i,(a,b) in enumerate(E):
        if r>>i&1: A[a]|=1<<b; A[b]|=1<<a
    row=[0]*64
    for v in range(1,64): row[v]=row[v&(v-1)]^A[(v&-v).bit_length()-1]
    w=row[63]
    if not w: continue
    X=[1<<i for i in range(n)]; In=set(X)
    for a in X:
        ra=row[a]
        for b in X:
            if (ra&b).bit_count()&1 and a^b not in In: In.add(a^b); X.append(a^b)
    R={}
    for v in X: R.setdefault(row[v],v)
    if w in R: continue
    no+=1
    if not any((w^q) in R and not (q&R[w^q]).bit_count()&1 for q in R): need3+=1; ex.append([e for i,e in enumerate(E) if r>>i&1])
print('no one thing',no,'two silent things not enough',need3,ex[:3])
