# own check, from the definitions: records where each two meet once. Is a minus there between two things that mean the same?
from functools import lru_cache
@lru_cache(None)
def kind(a): return {'x':1,'y':2}[a] if isinstance(a,str) else kind(a[0])^kind(a[1])
@lru_cache(None)
def depth(a): return 0 if isinstance(a,str) else 1+max(depth(a[0]),depth(a[1]))
@lru_cache(None)
def word(a):
    if isinstance(a,str): return 0,kind(a)
    (s,p),(t,q)=word(a[0]),word(a[1]); return s^t^(p>>1&1&q),p^q
other=lambda a,b: kind(a)!=kind(b) and kind(a)*kind(b)!=0
x,y='x','y'; c=(x,y); b=(c,y); W1=(((x,y),b),c); W2=(((x,c),b),y)
def into(a): return set() if isinstance(a,str) else {a}|into(a[0])|into(a[1])
A=into(W1)|into(W2)
print('acts',len(A),'| lawful',all(other(p,q) for p,q in A),'| an act and its turned round both there',any((q,p) in A for p,q in A),'| mean',kind(W1),kind(W2),'| signs',word(W1)[0],word(W2)[0])
# which fraction of once-records (in step) up to 9 acts has such a minus: first number of acts at which one is possible, and if it can be avoided
def step(front):
    out=set()
    for k in front:
        T=[x,y]+list(k)
        left=[(a,b) for a in T for b in T if other(a,b) and (a,b) not in k and (b,a) not in k]
        m=min(max(depth(a),depth(b)) for a,b in left)
        for e in left:
            if max(depth(e[0]),depth(e[1]))==m: out.add(k|{e})
    return out
F={frozenset()}
for n in range(1,10):
    F=step(F); h=sum(any(kind(a)==kind(b) and word(a)[0]!=word(b)[0] for a in [x,y]+list(k) for b in k) for k in F); print(n,'acts: sets',len(F),'with a minus',h)
