"""Pure integer exterior. All arrays have indices 0..2**n-2 for actors 1..2**n-1."""
from collections import defaultdict,Counter
from itertools import product
from pathlib import Path

def B(i,j):
    return ((((i&85)<<1)|((i&170)>>1))&j).bit_count()&1

def bank(n,strict=False):
    return tuple(tuple((-2 if strict else 0) if i==j else 2+B(i,j)
                for j in range(1,1<<n)) for i in range(1,1<<n))

def update(L,i,j,strict=False,inverse=False):
    # ordered links H(i,j) from i to j, i the actor and j the target
    s=-1 if inverse else 1
    M=list(map(list,L))
    for k in range(len(L)):
        if k==j:continue
        M[k][j]+=s*L[k][i]*L[i][j]
        M[j][k]+=(1 if strict else -s)*L[j][i]*L[i][k]
    return tuple(map(tuple,M))

def act(K,x,w):
    h=K[x-1]
    for a in w:
        q=h[a-1]
        assert q%2==1
        h=tuple(v+q*u for v,u in zip(h,K[a-1]))
    return h

def recover(K,h):
    # No supplied duration, target or sequence.
    w=[]
    while min(h)>0:
        p=min(h)
        assert h.count(p)==1
        a=h.index(p)
        w.append(a+1)
        h=tuple(v-p*u for v,u in zip(h,K[a]))
    return K.index(h)+1,tuple(reversed(w))

def reduced(w):
    r=[]
    for a in w:
        if r and r[-1]==a:r.pop()
        else:r.append(a)
    return tuple(r)

def partial(n,w):
    out=[]
    for x in range(1,1<<n):
        for a in w:
            if not B(a,x):x=0;break
            x^=a
        out.append(x)
    return tuple(out)

def triples(n):
    K,L=bank(n),bank(n,True)
    P=range(1,1<<n)
    classes=defaultdict(list)
    tests=0
    for w in product(P,repeat=3):
        f=partial(n,w)
        if not any(f):continue
        classes[f].append(w)
        for x,y in enumerate(f,1):
            if not y:continue
            h=act(K,x,w)
            assert recover(K,h)==(x,w)
            l=act(L,x,w)
            assert l==act(L,x,reduced(w))
            assert all(B(a,y)==h[a-1]%2==l[a-1]%2 for a in P)
            tests+=1
    pairs=Counter()
    for f,W in classes.items():
        x=next(i for i,y in enumerate(f,1) if y)
        for M in (K,L):
            assert len({act(M,x,w) for w in W})==(len(W) if M is K else len(set(map(reduced,W))))
        for i,w in enumerate(W):
            for v in W[:i]:pairs[reduced(w)==reduced(v)]+=1
    print('N',n,'triple paths',tests,'effects',len(classes),'pairs by strict collision',dict(pairs))
    for strict in [False,True]:
        for a,b,c in product(P,repeat=3):
            h=tuple(tuple((-2 if strict else 0) if i==j else 2+B(i,j)
                     for j in (a,b,c)) for i in (a,b,c))
            def go(m,i,j):
                t=update(m,i,j,strict)
                assert update(t,i,j,strict,not strict)==m
                if not strict:assert update(tuple(zip(*m)),i,j,False,True)==tuple(zip(*t))
                return t
            # Keep slots named by strands. Both final permutations reverse the three.
            assert go(go(go(h,0,1),0,2),1,2)==go(go(go(h,1,2),0,2),0,1)
        print('strict',strict,'braids and inverses',len(P)**3)

def native():
    # These are the parity predictions of the link dynamics. Native code computes
    # guarded products and independently compares the output with every basis probe.
    names=[''.join(a for j,a in enumerate('abcd') if i>>j&1) or 'z' for i in range(16)]
    lines=Path('Respell.obl').read_text().splitlines()[:18]
    lines[0]='model Links {'
    for i,(x,w) in enumerate([(3,(1,1,2)),(3,(2,3,3)),(2,(1,2,3)),(2,(3,2,1)),
                              (10,(1,4)),(10,(4,1)),(10,(1,2,5)),(10,(3,2,7))]):
        h=act(bank(4),x,w)
        p=names[x]
        for a in w:p=f'produce({names[a]},{p})'
        for j,a in enumerate([1,2,4,8]):
            tag=f'n{i}p{j}'
            lines.append(f'case {tag} = [{p},{p}]')
            lines.append(f'read zz{tag} = other(compare(a,{tag}),compare(a,{tag}))')
            lines.append(f'prove force(zz{tag},0,compare({names[a]},{tag}),{h[a-1]%2})')
    Path('exterior/Links.obl').write_text('\n'.join(lines)+'\n')

if __name__=='__main__':
    for n in [2,4]:triples(n)
    for w,v,x in [((1,1,2),(2,3,3),3),((1,2,3),(3,2,1),2),((1,1,2,2),(2,2,1,1),3)]:
        assert partial(2,w)==partial(2,v)
        for strict in (True,False):
            K=bank(2,strict)
            print('strict',strict,'start',x,w,act(K,x,w),v,act(K,x,v))
    native()
