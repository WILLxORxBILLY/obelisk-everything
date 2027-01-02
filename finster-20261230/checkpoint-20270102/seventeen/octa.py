"""Three cells = 8 points; things = even sets of points up to complement (63), other = odd overlap.  The least world that keeps records (E6): charge q = |A|/2 + overlap with z = {6,7} (mod 2); made = charge 1.
For each full silent set S (135): which of its 7 things are made?  Which places can be reached by made goings (pairs)?  How many MADE sure facts lie between two places?"""
import itertools,collections
pc=lambda x:bin(x).count('1'); F=255; z=0b11000000
T=sorted({min(a,F^a) for a in range(256) if pc(a)%2==0}-{0}); assert len(T)==63
other=lambda a,b:pc(a&b)&1; add=lambda a,b:min(a^b,F^a^b)
q=lambda a:(pc(a)//2+pc(a&z))&1                       # the same for a and its complement
assert all(q(a)==q(F^a) for a in T); made=[a for a in T if q(a)]; pair=lambda i,j:min(1<<i|1<<j,F^(1<<i|1<<j))
print('made',len(made),' made pairs',[sum(q(pair(i,j)) for i,j in itertools.combinations(range(8),2))],' charge fits comparing:',all((q(add(a,b)) if add(a,b) else 0)==(q(a)+q(b)+other(a,b))%2 for a in T for b in T))
S=set()
for a,b in itertools.combinations(T,2):
    if other(a,b): continue
    for c in T:
        if c not in (a,b,add(a,b)) and not other(a,c) and not other(b,c):
            ab=add(a,b); S.add(frozenset((a,b,c,ab,add(a,c),add(b,c),add(ab,c))))
print('full silent sets',len(S)); C=collections.Counter(); D=collections.Counter()
for s in S:
    m=[a for a in s if q(a)]; w=[a for a in made if all(other(a,x) for x in m)]
    allapart=all(sum(other(pair(i,j),x) for x in s) for i,j in itertools.combinations(range(8),2))
    d={(i,j):sum(other(pair(i,j),x) for x in m) for i,j in itertools.combinations(range(6),2)}   # the six places that made pairs join
    deg=sorted(collections.Counter(d.values()).items()); opp=[e for e in d if d[e]==4]
    C[('all 8 places told apart' if allapart else 'not all',"made %d of 7"%len(m),'the made ones add up to nothing: %s'%(add(add(m[0],m[1]),add(m[2],m[3]))==0 if len(m)==4 else None),'facts between two of the six places: %s'%deg,'opposite pairs cover the six: %s'%(len(opp)==3 and len({x for e in opp for x in e})==6),'z is other to all made ones: %s'%(min(z,F^z) in w))]+=1
for k,v in C.items(): print(v,*k,sep=' | ')
