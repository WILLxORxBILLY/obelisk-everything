# 1. One x and one y, one act at a time, each ready one as likely: what does the whole mean, act by act? 2. Starts of n x and k y. 3. Is the split into three sorts exclusive?
import random, itertools
from collections import Counter
random.seed(45); N={0:'nothing',1:'x',2:'y',3:'both'}
tot=Counter(); last=[]
for run in range(200):
    T=[1,2]; done=set(); w=3; c=Counter()
    for act in range(1500):
        while True:   # any two at random until they are other and not done: each ready act is as likely
            i=random.randrange(len(T)); j=random.randrange(len(T))
            if T[i]!=T[j] and (i,j) not in done: break
        done.add((i,j)); T.append(T[i]^T[j]); w^=T[-1]; c[N[w]]+=1
    tot+=c
s=sum(tot.values()); print('one at a time, 200 runs of 1500 acts: share of moments at which the whole means',{k:round(v/s,3) for k,v in tot.items()})
print('n x and k y, the whole means:',{(n,k):N[(n%2)*1^(k%2)*2] for n in range(1,4) for k in range(1,4)})
# 3. smallest starts where the start items' sum is also the meaning of a made thing AND of two or more made things silent to each other
def scan(n):
    E=list(itertools.combinations(range(n),2)); res=Counter(); ex={}
    for r in range(1,1<<len(E)):
        A=[0]*n
        for i,(a,b) in enumerate(E):
            if r>>i&1: A[a]|=1<<b; A[b]|=1<<a
        row=[0]*(1<<n)
        for v in range(1,1<<n): row[v]=row[v&(v-1)]^A[(v&-v).bit_length()-1]
        X=[1<<i for i in range(n)]; In=set(X)
        for a in X:
            for b in X:
                if bin(row[a]&b).count('1')&1 and a^b not in In: In.add(a^b); X.append(a^b)
        w=row[(1<<n)-1]; f=lambda a,b: bin(row[a]&b).count('1')&1
        one=[v for v in X if row[v]==w]
        two=next(((a,b) for a,b in itertools.combinations_with_replacement(X,2) if not f(a,b) and row[a]^row[b]==w),None)
        three=next((t for t in itertools.combinations(X,3) if not f(t[0],t[1]) and not f(t[0],t[2]) and not f(t[1],t[2]) and row[t[0]]^row[t[1]]^row[t[2]]==w),None) if n<6 else None
        key=('nothing' if w==0 else 'one thing' if one else 'no one thing','also one thing' if one else '-','also two silent' if two else '-','also three silent' if three else '-')
        res[key]+=1; ex.setdefault(key,([e for i,e in enumerate(E) if r>>i&1],[bin(v) for v in one[:2]],two and [bin(v) for v in two],three and [bin(v) for v in three]))
    print('items',n)
    for k,v in sorted(res.items()): print('  ',k,v,ex[k])
for n in (2,3,4): scan(n)
