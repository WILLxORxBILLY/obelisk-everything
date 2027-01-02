# separate program: the 3-state machine told only the meanings at hand and ONE comparison, x with the whole
import itertools
def deep(n):
    m={'x':1,'y':2}; R=['x','y']
    for _ in range(n):
        for u in list(R):
            for v in list(R):
                if m[u]!=m[v] and (u,v) not in m: m[(u,v)]=m[u]^m[v]; R.append((u,v))
    return R
def run(news,N):
    m={'x':1,'y':2}; L=['x','y']; on={'x','y'}; w=1^2; hand='x'; p=0; q=None; bits=[]
    def act(a,b):
        nonlocal w
        if m[a]!=m[b] and (a,b) not in on: t=(a,b); m[t]=m[a]^m[b]; L.append(t); on.add(t); w^=m[t]
    for n in range(N):
        b=news(w,len(L)); u=L[p]; bits.append(b)
        if q is None: q=(b,); act('y' if m[u]==1 else 'x',u)
        elif q[0]==b: q=None; act(hand,u); act(u,hand); p+=1
        else: q=None; hand=u; p=0
    return on,len(L)
D=deep(3)
for name,f in (('x with the whole',lambda w,n:w in (2,3)),('nothing (always the same answer)',lambda w,n:False)):
    on,l=run(f,400000); print(name,'| made',l,'| of the',len(D),'allowed things up to 3 deep:',sum(t in on for t in D))
