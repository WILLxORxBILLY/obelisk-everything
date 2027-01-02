# My own recheck of the audit's two counterexamples.
import random
B=lambda u,v:u!=v and u and v
def mean(d): return d if isinstance(d,int) else mean(d[0])^mean(d[1])
def m(d): return d[1] if d[0]=='s' else m(d[1])^m(d[2])
def depth(d): return 0 if d[0]=='s' else 1+max(depth(d[1]),depth(d[2]))
def full(X,law,D):
    c=[0]*4
    for i in X: c[m(i)]+=1
    return [('t',a,x) for a in X for x in X if a!=x and m(a)!=m(x) and law(c,m(a),m(x)) and ('t',a,x) not in X and max(depth(a),depth(x))<D]
rnd=random.Random(2)
skip=lambda c,u,v: not (sum(c)==4 and c[u]==1 and c[v]==1)        # forbids for a while, only at exactly four items
ends=set(); st=frozenset({('s',1,0),('s',2,1)}); stuck=0
for _ in range(300):
    X=set(st)
    while True:
        A=full(X,skip,2)
        if not A: break
        X|=set(rnd.sample(A,rnd.randint(1,len(A))))
    ends.add(frozenset(X))
print('law that forbids for a while: different endings (items of depth 2 or less) in 300 random orders:',len(ends),'| items',[len(e) for e in ends][:3])
# one pair, start {is, isnt, both, both}: a law without names, more company never forbids, a step happens, and some pair is never performed
def closes(law,start,D=3):
    X={('s',k,i) for i,k in enumerate(start)}
    while True:
        A=full(X,law,D)
        if not A or len(X)>3000: return X,A
        X|=set(A)
law=lambda c,u,v:c[6-u-v if u+v<6 else 0]>=2                      # perform (u,v) if at least two items have the third meaning
X,A=closes(law,[1,2,3,3],D=3); c=[0]*4
for i in X: c[m(i)]+=1
print('start is, isnt, both, both; counts at the end',c[1:],'| allowed pairs at the start:',[(u,v) for u in (1,2,3) for v in (1,2,3) if u!=v and law([0,1,1,2],u,v)],'| never allowed:',[(u,v) for u in (1,2,3) for v in (1,2,3) if u!=v and not law(c,u,v)])
