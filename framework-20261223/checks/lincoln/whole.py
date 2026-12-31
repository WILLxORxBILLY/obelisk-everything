# Every start of two to six items with any net of others. All that is there at the end of any beat, taken together, means what the start items mean together (round 43). Is that the meaning of one of the things that are ever there?
import itertools
print('items | starts with others | whole is nothing | it is a start item | it is a made thing | no one thing | of those in one world | mark even among one-thing cases | mark odd and no one thing')
for n in range(2,7):
    E=list(itertools.combinations(range(n),2)); c=[0]*8
    for r in range(1,1<<len(E)):
        A=[0]*n
        for i,(a,b) in enumerate(E):
            if r>>i&1: A[a]|=1<<b; A[b]|=1<<a
        row=[0]*(1<<n)
        for v in range(1,1<<n): row[v]=row[v&(v-1)]^A[(v&-v).bit_length()-1]
        S=[1<<i for i in range(n)]; X=list(S); In=set(X)
        for a in X:
            for b in X:
                if bin(row[a]&b).count('1')&1 and a^b not in In: In.add(a^b); X.append(a^b)
        w=row[(1<<n)-1]; mark=(n+bin(r).count('1'))&1
        s=1
        while True:
            t=s
            for i in range(n):
                if s>>i&1: t|=A[i]
            if t==s: break
            s=t
        one=s==(1<<n)-1
        c[0]+=1
        if w==0: c[1]+=1
        elif w in {row[v] for v in S}: c[2]+=1; c[6]+=not mark
        elif w in {row[v] for v in X}: c[3]+=1; c[6]+=not mark
        else: c[4]+=1; c[5]+=one; c[7]+=mark
    print(n,c)
