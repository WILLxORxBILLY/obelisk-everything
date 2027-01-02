from fold import *
from history import dump
from functools import lru_cache
from math import isqrt
import json
d=json.load(open('access/panel.json'))
A=json.load(open('encoder/one.json'))['keys']
P=d['data'];M={}
for q in range(17,d['winner'][0]+1,8):
    if all(q%i for i in range(2,isqrt(q)+1)):
        m=sum((pow(q,p//2,p)==p-1)<<i for i,p in enumerate(P))
        if m:M.setdefault(m,[]).append(q)
Q=sorted((v[1],m) for m,v in M.items() if len(v)>1)
cases=[]
for count in range(8,len(Q)+1):
    U=Q[:count]
    cols=[sum(parity(x&m)<<i for i,x in enumerate(A)) for q,m in U]
    @lru_cache(None)
    def solve(S,h):
        n=S.bit_count()
        if n<=1:return -1
        if n>1<<h:return None
        for bal,j,T in sorted((abs(n-2*(S&c).bit_count()),j,S&c) for j,c in enumerate(cols)):
            if not T or T==S:continue
            if solve(T,h-1)!=None and solve(S^T,h-1)!=None:return j
        return None
    allkeys=(1<<len(A))-1
    attainable=solve(allkeys,8)!=None
    print(U[-1],attainable,solve.cache_info(),flush=True)
    cases.append([U[-1][0],attainable,solve.cache_info().currsize])
    if attainable:break
assert attainable
tree=[];depths=[]
def emit(S,h):
    i=len(tree);tree.append(None)
    j=solve(S,h)
    if j<0:
        tree[i]=[-1,A[S.bit_length()-1]]
        depths.append(8-h)
    else:
        t=S&cols[j];tree[i]=[j,emit(S^t,h-1),emit(t,h-1)]
    return i
emit(allkeys,8)
for x in A:
    i=0
    while tree[i][0]>=0:i=tree[i][1+parity(x&U[tree[i][0]][1])]
    assert tree[i][1]==x
print(len(tree),sum(depths),max(depths))
dump('adaptive.json',dict(options=Q,cases=cases,tree=tree,depths=depths))
def partition(S,I):
    B=[S]
    for j in I:
        B=[u for b in B for u in (b&cols[j],b&~cols[j]) if u]
    return B
panels=[];menus=[]
for r in (9,10,11,12,13):
    for I in itertools.combinations(range(len(U)),r):
        if len(partition(allkeys,I))<len(A):continue
        if r==9:panels.append(I)
        @lru_cache(None)
        def test(S,h):
            if S.bit_count()<=1:return True
            if S.bit_count()>1<<h:return False
            return any(test(S&cols[j],h-1) and test(S&~cols[j],h-1) for j in I if 0<(S&cols[j])<S)
        if test(allkeys,8):menus.append(I)
    if menus:break
print('fixed',len(panels),'adaptive',r,len(menus))
@lru_cache(None)
def finish(S,k):
    if S.bit_count()>1<<k:return None
    for J in itertools.combinations(range(len(U)),k):
        if len(partition(S,J))==S.bit_count():return J
    return None
batches=[]
for r in range(1,8):
    for I in itertools.combinations(range(len(U)),r):
        B=partition(allkeys,I)
        if all(finish(S,8-r)!=None for S in B):
            batches.append(dict(first=I,last=[finish(S,8-r) for S in B]));break
print('two-round',[len(x['first']) for x in batches])
dump('menus.json',dict(affine=panels,adaptive=menus,batches=batches))
