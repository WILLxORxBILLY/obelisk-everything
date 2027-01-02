"""Papers 19. The local interpreter scans every incident rule. No phase counter in the guard."""
from pathlib import Path
import os,sys,json
os.chdir(Path(__file__).resolve().parent)
sys.path.insert(0,os.getcwd())
from collections import deque,Counter
from itertools import product
from functools import lru_cache
A=tuple(i^1 for i in range(8))
C=(5,0,2,7,6,4,1,3)
def logic(kind,d,q):
    r=q&1;p=q>>1
    if kind=='H':
        y=(A,C)[p][d+4*r]
        return y%4,2*p+y//4
    if kind=='D':return (d&2)|r,(d&1)+2*p
    if kind=='P':return (d&2)|p,r+2*(d&1)
    assert kind=='-'
    return d,q^(2*(d&1)*r)

def tag(t,p,d,z=0):return t,p,d,z
TAGS=[tag(t,p,d,z)for t,m in zip('WIRJKL',[4,1,1,2,2,4])for p,d in product(range(2),range(4))for z in range(m)]
ix={a:i for i,a in enumerate(TAGS)}
def cross(prev,x):
    _,u,_,q=prev;t,p,d,z=x
    return {'W':(p^u)if prev[0]=='W' else 1,'I':1,'R':q&1,'J':1-z,'K':q>>1,'L':1-(z>>1)}[t]
@lru_cache(None)
def rules(kind):
    rows=[]
    for x in TAGS:
        t,p,d,z=x
        def put(y,g=None):rows.append((x,y,g))
        if t=='W':put(tag('I',p,d),0)
        if t=='I':put(tag('R',p,d))
        if t=='R':
            for b in (0,1):put(tag('J',p,d,b),b)
        if t=='J':put(tag('K',p,d,z))
        if t=='K':
            for b in (0,1):put(tag('L',p,d,z+2*b),b)
        if t=='L':
            D,Q=logic(kind,d,z)
            put(tag('W',p^1,D,Q))
    return rows
@lru_cache(None)
def live(kind,prev,x):
    # actor u+v, local clique pairing. On its two possible hits,
    # the local comparison against v is exactly [x != v].
    out=[]
    for i,(u,v,g) in enumerate(rules(kind)):
        if ((x!=u)^(x!=v)) and ((x!=v) if g is None else (cross(prev,x)==g)):
            out.append((i,v if x==u else u))
    return tuple(out)
def active(kinds,X):
    return [(i,j,v)for i,k in enumerate(kinds)for j,v in live(k,X[i-1],X[i])]
def step(kinds,X):
    rows=active(kinds,X)
    assert len(rows)==1,(kinds,X,rows)
    i,j,v=rows[0]; X[i]=v
    return i,j
def rotate(xs):return xs[-1:]+xs[:-1]
def plan(n,m):
    # n tail data symbols, m program bits (including one each on the arriving bus).
    assert n>0 and m>0
    k='H'+'D'*(n-1)+'P'*(m-1)
    while len(k)<3 or len(k)%6!=3:k+='-'
    return k
def initial(h,data,program):
    k=plan(len(data),len(program));mem=[h]+list(data[:-1])+list(program[:-1])
    mem += [0]*(len(k)-len(mem))
    q=data[-1]+2*program[-1];st=[None]*len(k)
    # Invert one sweep to recover all old outgoing bus fields.
    for i in reversed(range(len(k))):
        st[i]=tag('W',i%2,mem[i],q)
        (d,q),=[(d,r) for d,r in product(range(4),repeat=2)if logic(k[i],d,r)==(mem[i],q)]
    return k,st
def decode(k,st):
    assert all(t=='W'and p==st[0][1]^(i%2) for i,(t,p,d,z) in enumerate(st))
    q=st[-1][3]
    return st[0][2],[s[2]for a,s in zip(k,st)if a=='D']+[q&1],[s[2]for a,s in zip(k,st)if a=='P']+[q>>1]
def reference(h,data,pr):
    H,q=logic('H',h,data[-1]+2*pr[-1])
    return H,[q&1]+data[:-1],rotate(pr)
def run(h,data,pr,laps,record=False):
    k,X=initial(h,data,pr);frames=[];state=(h,data,pr)
    pool=set(active(k,X))
    for j in range(laps):
        for _ in range(6*len(k)):
            if record:before=[ix[t] for t in X]
            assert len(pool)==1
            i,u,v=pool.pop()
            X[i]=v
            # Only changed incident pairs can change their answers.
            for l in [i,(i+1)%len(k)]:
                for a,b in live(k[l],X[l-1],X[l]):pool.add((l,a,b))
            if record:assert pool==set(active(k,X))
            if record:frames.append([before,i,u])
        state=reference(*state)
        assert decode(k,X)==state
        Y=initial(*state)[1]
        assert X==[(t,p^((j+1)%2),d,z)for t,p,d,z in Y]
    return state,frames
def local():
    print('local tags',len(TAGS))
    for k in 'HDP-':
        assert len({logic(k,d,q) for d,q in product(range(4),repeat=2)})==16
        assert len(rules(k))==136
        count=Counter()
        for prev,x in product(TAGS,repeat=2):
            rows=live(k,prev,x);count[len(rows)]+=1
            assert len(rows)==(x[0]!='W' or (prev[0]=='W' and x[1]==prev[1])),(prev,x,rows)
            if rows:assert rules(k)[rows[0][0]][0]==x
        for p,d,old,incoming in product(range(2),range(4),range(4),range(4)):
            x=tag('W',p,d,old);prev=tag('W',p,0,incoming)
            for t in 'WIRJKL':
                assert x[0]==t
                (_,x),=live(k,prev,x)
            assert x==tag('W',1-p,*logic(k,d,incoming))
        print(k,'rules',len(rules(k)),'local live histogram',dict(count))
    # Exact global state graph for a small ring, including every intermediate cut.
    states=set();images=set();k='HDP'
    for h in range(4):
        for a,b,c,d in product(range(2),repeat=4):
            _,X=initial(h,[a,b],[c,d])
            for t in range(36):
                assert tuple(X)not in states
                states.add(tuple(X));step(k,X);images.add(tuple(X))
    assert images==states and len(states)==2304
    print('HDP closed orbit union',len(states),'states, unique successors and predecessors')
    # Explicit isomorphic replacement and inconsistent stale-message collision
    k,X=initial(0,[0,0],[0,0]);Y=X.copy();Y[0]=tag('W',0,0,1)
    assert X!=Y
    step(k,X);step(k,Y);assert X==Y
    print('invalid old message coalesces after one act')
if __name__=='__main__':local()
