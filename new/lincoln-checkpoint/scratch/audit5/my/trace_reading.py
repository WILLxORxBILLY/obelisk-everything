# F21 reading. A trace h is a word of start items; the probe y is the continuation; the view is "is y other to what the word makes of it": Q_h(y) = B(y, h.y).
# Claim tested: for EVERY table D (any size tested, independent or not) and EVERY query of F4 there is a word h of start items with Q_h(y) = q(y) for every y.
import itertools, random
def pc(x): return bin(x).count('1')
def mk(n,mask,pairs):
    adj=[0]*n
    for k,(i,j) in enumerate(pairs):
        if mask>>k&1: adj[i]|=1<<j; adj[j]|=1<<i
    N=1<<n; img=[0]*N
    for u in range(1,N):
        l=u&-u; img[u]=img[u^l]^adj[l.bit_length()-1]
    return img
def run(n,img,leaves):
    # reduce the leaves to mutually silent available things, carrying the word (of start items) whose action is the turn by that thing
    L=[(1<<i,[i]) for i in leaves]
    while True:
        hit=None
        for p in range(len(L)):
            for r in range(p+1,len(L)):
                if pc(img[L[p][0]]&L[r][0])&1: hit=(p,r); break
            if hit: break
        if not hit: break
        p,r=hit; (u,wu),(v,wv)=L[p],L[r]
        L=[L[k] for k in range(len(L)) if k not in (p,r)]+[(u^v,wu+wv+wu)]
    return L,[i for _,w in L for i in w]
def act(img,w,y):
    for i in w:
        if pc(img[1<<i]&y)&1: y^=1<<i
    return y
tested=0; longest=0; parity_ok=True
for n in range(1,6):
    pairs=list(itertools.combinations(range(n),2))
    for m in range(1<<len(pairs)):
        img=mk(n,m,pairs)
        for q in range(1<<n):
            leaves=[i for i in range(n) if q>>i&1]; L,w=run(n,img,leaves); longest=max(longest,len(w))
            for y in range(1<<n):
                assert pc(img[y]&act(img,w,y))&1 == pc(img[q]&y)&1
            par=(len(leaves)+sum(1 for i,j in itertools.combinations(leaves,2) if pc(img[1<<i]&(1<<j))&1))&1
            parity_ok&=(len(L)&1)==par; tested+=1
print('exhaustive n<=5: tables x queries tested',tested,'all enacted as a word; longest word',longest,'; parity of query = parity of number of silent turns:',parity_ok)
rnd=random.Random(5); t=0
for n in (7,8,10):
    pairs=list(itertools.combinations(range(n),2))
    for _ in range(150):
        img=mk(n,sum(1<<k for k in range(len(pairs)) if rnd.random()<rnd.choice((.2,.5,.8))),pairs)
        for _ in range(20):
            q=rnd.randrange(1<<n); L,w=run(n,img,[i for i in range(n) if q>>i&1])
            for y in range(1<<n) if n<9 else [rnd.randrange(1<<n) for _ in range(200)]: assert pc(img[y]&act(img,w,y))&1 == pc(img[q]&y)&1
            t+=1
print('random n=7,8,10:',t,'queries, all enacted as a word')
# the smallest case in ENACT.md: a,b | c,d
n=4; pairs=list(itertools.combinations(range(4),2)); img=mk(4,sum(1<<k for k,p in enumerate(pairs) if p in ((0,1),(2,3))),pairs)
nm='abcd'
for q in range(16):
    leaves=[i for i in range(4) if q>>i&1]; L,w=run(4,img,leaves); print('  query',''.join(nm[i] for i in leaves) or 'nothing','-> trace',''.join(nm[i] for i in w) or '(empty)','| turns:',len(L))
# ENACT's own "perform everything, keep everything" law: is h.y present whenever y is?
X={1,2,4,8}; 
while True:
    Y=X|{u^v for u in X for v in X if pc(img[u]&v)&1}
    if Y==X: break
    X=Y
print('under the law that performs everything, for q=[a,c]: every present y has a present y\' = c.(a.y), and y other to y\' iff q(y)=1:',
      all(act(img,[0,2],y) in X and (pc(img[y]&act(img,[0,2],y))&1)==(pc(img[5]&y)&1) for y in X), 'on',len(X),'present meanings')
