# Every start of two to five items with any net of others; all that is ever made, by meanings (answers to the start items). For each two meanings p and c that are there: is p other to c just when some q makes c with it? How many meanings could have made c? How far back can p be?
import itertools
bad=back=0; pairs=0; far={}; one=None; tab={}
for n in range(2,6):
    E=list(itertools.combinations(range(n),2))
    for r in range(1<<len(E)):
        A=[0]*n
        for i,(a,b) in enumerate(E):
            if r>>i&1: A[a]|=1<<b; A[b]|=1<<a
        row=[0]*(1<<n)
        for v in range(1,1<<n): row[v]=row[v&(v-1)]^A[(v&-v).bit_length()-1]
        f=lambda a,b: bin(row[a]&b).count('1')&1
        X=[1<<i for i in range(n)]; In=set(X)
        for a in X:
            for b in X:
                if f(a,b) and a^b not in In: In.add(a^b); X.append(a^b)
        # meanings: rows
        rep={}
        for v in X: rep.setdefault(row[v],v)
        M=list(rep.values())
        makes={c:set() for c in rep}
        for p in M:
            for q in M:
                if f(p,q): makes[row[p^q]].add(row[p])
        for c in M:
            pos=makes[row[c]]
            for p in M:
                pairs+=1
                bad+= (row[p] in pos)!=bool(f(p,c))
            if r==1 and n==2: one=(len(M),len(pos))
        # steps back: 1 if could be a maker, 2 if could be a maker of a possible maker ...
        for c in M:
            seen={row[c]:0}; lay=[c]; d=0
            back1={}
            cur=set(makes[row[c]]); d=1; dist={}
            while cur-set(dist):
                for k in cur-set(dist): dist[k]=d
                cur=set().union(*(makes[k] for k in dist)); d+=1
            for k in dist: far[dist[k]]=far.get(dist[k],0)+1
print('pairs of meanings',pairs,'| "other" and "could have made" disagree',bad)
print('one x and one y: meanings',one[0],', could have made a given one:',one[1])
print('steps back at which a meaning can first stand in the past of another:',far)
