from itertools import product,combinations
from functools import cache
def qlist(C):
 for n in range(1,len(C)+1):
    for L in combinations(C,n):
        for A in product(*L):yield A
def step(S,C,q):
 D=[T for T in C if not any(x in q for x in T)]
 G=tuple(sorted(x for T in C if T not in D for x in T if x not in q))
 if len(G)>1:D.append(G)
 D=tuple(sorted(D))
 mask=sum(1<<x for x in q)
 live=sum(1<<x for B in D for x in B)
 return tuple((tuple(sorted(set(a&live for a in S if (a&mask).bit_count()%2==b))),D) for b in (0,1))
@cache
def win(S,C):
 if not S:return 'vacuous'
 if not C:return None
 n=sum(len(x)-1 for x in C)
 if len(S)*2>1<<n:return None
 for T in C:
    for x in T:
        if all((s^S[0])&(1<<x)==0 for s in S):return ('fixed',x)
 for q in qlist(C):
    if any(i==T[1] for T in C if len(T)==2 for i in q):continue
    if all(win(*t) for t in step(S,C,q)):return q
 return None
S=tuple(sum(3<<(2*j)for j in range(7)if i>>j&1)for i in range(128) if i&3!=3 and i&12!=12 and i&112!=112)
C=tuple((i,i+1)for i in range(0,14,2))

# Compile a decision tree, inserting a final single read for a three-port output.
def compile_tree(S,C):
    q=win(S,C)
    if not q or q=='vacuous':raise ValueError((S,C))
    if q[0]=='fixed':
        x=q[1]
        T=next(t for t in C if x in t)
        if len(T)==2:
            assert all((s^S[0])&(1<<y)==0 for y in T for s in S)
            return ['keep',list(T),[(S[0]>>v)&1 for v in T]]
        assert len(T)==3
        q=(next(y for y in T if y!=x),)
    return [list(q)]+[compile_tree(T,D) if T else None for T,D in step(S,C,q)]

def run(tree,x):
    active=list(C)
    bits=''
    while tree[0]!='keep':
        q=tree[0]
        involved=[t for t in active if set(t)&set(q)]
        assert len(involved)==len(q)
        assert len(q)==3 if bits=='' else len(q)<=2
        for t in involved:active.remove(t)
        new=tuple(sorted(j for t in involved for j in t if j not in q))
        if len(new)>1:active.append(new)
        u=sum((x>>j)&1 for j in q)%2
        bits+=str(u)
        tree=tree[1+u]
        assert tree is not None
    assert tuple(tree[1]) in active
    assert tree[2]==[(x>>j)&1 for j in tree[1]]
    return bits,tree[1],tree[2]

if __name__=='__main__':
    import json
    from collections import Counter
    tree=compile_tree(S,C)
    with open('decision.json','w') as f:json.dump(tree,f,indent=1)
    results=[run(tree,x) for x in S]
    print('PPT',len(S),'states, root',tree[0], 'depth histogram',sorted(Counter(len(t) for t,_,_ in results).items()))
    for t,ports,signs in sorted(set((t,tuple(u),tuple(v))for t,u,v in results)):
        print(t,ports,signs)
    for mask in [3,12,112]:
        missing=0
        for x in range(128):
            if all(x&m!=m for m in [3,12,112] if m!=mask):
                try:run(tree,sum(3<<(2*j)for j in range(7)if x>>j&1))
                except AssertionError:missing+=1
        assert missing
        print('remove clause',mask,'misses',missing)
