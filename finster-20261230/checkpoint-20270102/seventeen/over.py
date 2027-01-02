"""Places as single points (odd sets, up to complement).  Made acts of the least world with records: 36.  Who can be carried where, by one act and by many?"""
import collections; s=open('octa.py').read(); exec(s[:s.index("S=set()")])
n8=lambda a:min(a,F^a); act=lambda a,x:n8(x^a) if pc(x&a)&1 else x
def orbit(x):
    d={x:0}; Q=[x]
    for y in Q:
        for a in made:
            u=act(a,y)
            if u not in d: d[u]=d[y]+1; Q.append(u)
    return d
pts=[n8(1<<i) for i in range(8)]; d0=orbit(1); d6=orbit(1<<6)
print('from a place: reached',len(d0),' the six in',[d0.get(p) for p in pts[:6]],'acts; the two ends of c in',[d0.get(p) for p in pts[6:]])
print('from an end of c: reached',len(d6),' the other end',d6.get(1<<7),' the six',[d6.get(p) for p in pts[:6]])
print('sets met from a place, by size (1 = a place, 3 = no place):',dict(collections.Counter(min(pc(x),8-pc(x)) for x in d0)))
print('two acts that carry place 0 to an end:',sum(act(b,act(a,1)) in pts[6:] for a in made for b in made),' three acts:',sum(act(e,act(b,act(a,1))) in pts[6:] for a in made for b in made for e in made))
un=[a for a in T if a not in made]; C=collections.Counter(); K=collections.Counter()
for c in made:
    P=[x for x in un if other(c,x)]; A={x:{y for y in P if other(x,y)} for x in P}
    import itertools as it
    six=[s for s in it.combinations(P,6) if all(other(a,b) for a,b in it.combinations(s,2))]
    C[(len(P),len(six),all(set(add(x,c) for x in six[0])==set(six[1]) for _ in [0]) if len(six)==2 else None)]+=1
    for x in P: K[x]+=1
print('for each writer: (not made things other to it, sets of six each two other, the writer carries one six to the other):',dict(C)); print('each of the 27 is other to writers:',set(K.values()))
