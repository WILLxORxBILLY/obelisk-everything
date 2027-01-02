import itertools, collections
J8=[22,41,73,134,97,146,148,104]
par=lambda x:bin(x).count('1')&1
def form(J): return lambda x,y: par(sum(0 for _ in ()) or __import__('functools').reduce(lambda a,b:a^b,[J[i] for i in range(len(J)) if x>>i&1],0)&y)
import sys
J6=eval(sys.argv[1])
def rank(vs):
    b=[]
    for v in vs:
        for w in b: v=min(v,v^w)
        if v: b.append(v)
    return len(b)
for n,J in ((6,J6),(8,J8)):
    B=form(J)
    assert all(B(x,x)==0 for x in range(1<<n)) and all(B(x,y)==B(y,x) for x in range(1<<n) for y in range(1<<n))
    E=[1<<i for i in range(n)]; U=[14,13,11,7]+E[4:]
    print('rank',n,'nondegenerate',all(any(B(x,y) for y in range(1<<n)) for x in range(1,1<<n)))
    for nm,F in (('E',E),('U',U)):
        print(' ',nm,F,'table',[''.join(str(B(a,b)) for b in F) for a in F])
        c=collections.Counter(); ex={}
        for x,y in itertools.combinations(F,2):
            if not B(x,y): continue
            for z,w in itertools.combinations(F,2):
                if len({x,y,z,w})<4 or not B(z,w) or rank([x,y,z,w])<4: continue
                M=(B(x,z),B(x,w),B(y,z),B(y,w)); c[M]+=1; ex.setdefault(M,(x,y,z,w))
        print('   cross patterns among installed residents',len(c),'of 16;', 'all silent',c[0,0,0,0],ex.get((0,0,0,0)),'all other',c[1,1,1,1],ex.get((1,1,1,1)),'total',sum(c.values()))
B=form(J8); t=[7,39,103,71]; 
print('cycle',[(t[i]^t[(i+1)%4],B(t[i]^t[(i+1)%4],t[i])) for i in range(4)],'actors 32,64 other?',B(32,64),'refs',[(r,[B(r,x) for x in t]) for r in (3,35)])
print('held 3,35: B(3,32)',B(3,32), 'other(3,35)',B(3,35),'difference',3^35)
B=form(J6); t=[7,39,55,23]; print('rank 6 cycle',[(t[i]^t[(i+1)%4],B(t[i]^t[(i+1)%4],t[i])) for i in range(4)],'actors 32,16 other?',B(32,16))
