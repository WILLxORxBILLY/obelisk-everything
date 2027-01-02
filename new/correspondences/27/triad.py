"""An adaptive decoder on coherent sign support. All indices are zero based."""
from itertools import product,combinations
from functools import lru_cache
pairs=((0,0),(0,1),(1,0))
def words(n):return tuple(sorted(sum(w,()) for w in product(pairs,repeat=n)))
def forced(S):
    for j,v in enumerate(zip(*S)):
        if len(set(v))==1:return (j,v[0])
@lru_cache(None)
def win(S,k):
    if forced(S):return True
    if not k or len(S[0])==1:return False
    n=len(S[0])
    for i in range(n):
        for j in range(i,n):
            R=[[],[]]
            for a in S:
                # i=j reads a single sign, i<j checks disagreement and keeps i.
                t=a[i] if i==j else a[i]^a[j]
                R[t].append(a[:j]+a[j+1:])
            if all(not s or win(tuple(sorted(set(s))),k-1)for s in R):return True
    return False
def decode(w):
    a,b,c,d,e,f=w
    if a!=c:return 'AC split',('B' if a else 'D'),(b if a else d)
    if b!=e:return 'BE split',('A' if b else 'F'),(a if b else f)
    if a==b:return 'AB equal','A',a
    return 'AB split',('D' if a else 'F'),(d if a else f)
if __name__=='__main__':
    import collections
    for n in range(1,4):
        scores=[int(win(words(n),k))for k in range(1,5)]
        print('pairs',n,'win at depths 1..4',scores)
        assert scores==([0]*4 if n<3 else [0,0,0,1])
    tally=collections.Counter()
    for w in words(3):
        route,out,value=decode(w)
        assert value==w[ord(out)-65]==0
        tally[route]+=1
    print(len(words(3)),'sign strings, forced plus',dict(tally))
    for i in range(3):
        bad=[w for w in product((0,1),repeat=6) if all(w[j]+w[j+1]<2 for j in range(0,6,2)if j!=2*i) and decode(w)[2]]
        assert bad
        print('remove pair',i,'witness',bad[0])
