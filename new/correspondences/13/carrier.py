"""Exhaust the signed lift of the exact Integration 22 carrier."""
import sys,os
sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
from bank import *
def prepared(a,b):
 z=mul(b,a)
 e=mul(a,z)
 return (a,b,mul(z,b),mul(e,z),e,z)
def possible(r,strict):
 E=[{},{}]
 for w,s in words():
    if strict and len(set(w[:4]))!=4:continue
    c=code(w);assert len(c)==212
    t=pulse(r,c)
    assert hit(t[0],t[3])==s and pulse(t,c,True)==r
    assert grades(pulse(t,'1034' if s else ''))==grades(r)
    E[s].setdefault(t,[]).append(label(w))
 return E
def shortest(r):
 Q=deque([r]);seen={r:''}
 while Q:
    v=Q.popleft()
    for i in range(5):
        u=cross(v,i,True)
        if u not in seen:
            seen[u]=str(i)+seen[v]
            Q.append(u)
 return seen
def central(v,m):
 x=reduce(mul,[a for j,a in enumerate(v) if m>>j&1],0)
 assert x in [0,256]
 return x>>8
def sig(v,M):return ''.join(str(central(v,m)) for m in M)
def panel(C):
 K=[i for i in range(1,64) if not mask(i,grades(next(iter(C))))]
 for d in range(5):
    for M in combinations(K,d):
        if len(set(sig(v,M) for v in C))==len(C):return M
def tree(C):
 if len(C)==1:return next(iter(C))
 K=[i for i in range(1,64) if not mask(i,grades(next(iter(C))))]
 def search(T,d):
    if len(T)==1:return next(iter(T))
    if len(T)>1<<d:return None
    for m in K:
        a={v for v in T if not central(v,m)}
        if not a or a==T:continue
        x=search(a,d-1)
        if x is None:continue
        y=search(T-a,d-1)
        if y is not None:return [m,x,y]
 return search(set(C),(len(C)-1).bit_length())
def trial():
 a,b=1,16
 first=seed(a,b)
 D=[]
 for m in range(16):
    r=tuple(x^((m>>(i-2)&1)<<8) if i>=2 else x for i,x in enumerate(first))
    sets=[possible(r,j) for j in [True,False]]
    D.append([list(map(len,x))for x in sets])
    bfs=shortest(r)
    prices=[(max(len(panel(c)) for c in x),max(len(bfs[v]) for c in x for v in c)) for x in sets]
    assert all(t>=9 for a,t in prices) and prices[1][0]==4
    print('init',m,'max fixed and crossings',prices)
 print('endpoint spectra by initialization',D)
 assert [min(max(d[k]) for d in D) for k in [0,1]]==[4,6]
 r=prepared(a,b)
 assert r==tuple(x^(256 if i in [2,5] else 0)for i,x in enumerate(first))
 assert D[9]==[[4,4],[6,5]]
 table={}
 for strict in [True,False]:
    sets=possible(r,strict)
    for s,C in enumerate(sets):
        M=panel(C)
        P={sig(v,M):[seen[v],names] for v,names in C.items()}
        print('strict',strict,'marker',s,'closed masks',M,'clean lengths',sorted(len(x) for x,_ in P.values()))
        def compile(t):
            if isinstance(t,tuple):return seen[t]
            m,l,r=t
            return [m,compile(l),compile(r)]
        T=compile(tree(C))
        table[str(int(strict))+str(s)]=[M,P,T]
        for tag in tags:
            for i,j in product(range(2),repeat=2):
                a,b=[enter(tag,0)[k] for k in pair(tag)]
                v=prepared(a^(i<<8),b^(j<<8))
                for u,names in possible(v,strict)[s].items():
                    w,n=P[sig(u,M)]
                    assert n==names and pulse(u,w)==v
                    node=T;cost=0
                    while type(node)==list:
                        node=node[1+central(u,node[0])];cost+=1
                    assert node==w and cost<=3-int(strict)
 return json.dumps(table,indent=1)+'\n'
if __name__=='__main__':
 import sys
 seen=shortest(prepared(1,16))
 print('reverse BFS states',len(seen))
 T=trial()
 if '--write' in sys.argv:open('cleanup.json','w').write(T)
 assert open('cleanup.json').read()==T
