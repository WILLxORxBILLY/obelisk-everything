# separate check, sharing no code with the Lean. Exact whole numbers.
import json, random
from itertools import product
from math import comb
other=lambda a,b: a!=b and a*b!=0                       # one x and one y: 1, 2, 3 = x, y, x+y
def kind(a): return {'x':1,'y':2}[a] if isinstance(a,str) else kind(a[0])^kind(a[1])
def depth(a): return 0 if isinstance(a,str) else 1+max(depth(a[0]),depth(a[1]))
random.seed(1); out={}
# 1. the count, along 200 lawful runs in a random order, all acts of things at most two deep (the last ones are three deep)
moves=rest=itself=0
for _ in range(200):
    T=['x','y']; h=[]
    while True:
        R=[(a,b) for a in T for b in T if other(kind(a),kind(b)) and (a,b) not in h and max(depth(a),depth(b))<2]
        if not R: break
        e=random.choice(R); h.append(e); T.append(e)
    small=[a for a in T if depth(a)<2]
    cnt=lambda g,u,v:(1 if (u,v) in g else 0)+(1 if (v,u) in g else 0)
    for u,v in product(small,small):
        c=[cnt(h[:n],u,v) for n in range(len(h)+1)]
        if other(kind(u),kind(v)): assert c[0]==0 and c[-1]==2 and (1 in c or u==v); moves+=1
        else: assert set(c)=={0}; rest+=1
        if kind(u)==kind(v): itself+=1
out['count']=dict(other_pairs=moves,silent_pairs=rest,of_them_same_meaning=itself)
print(f'count of comparings, 200 runs: {moves} times two that are other go 0, 1, 2; {rest} times two that are silent stay 0 (in {itself} of them both mean the same)')
# 2. the price made of it: the least over gaps from -n to n grows without end if two are other; else it is 0
def price(a,b,c,K,g): return sum((a if i==j else b if other(K[i],K[j]) else c)*g[i]*g[j] for i in range(len(K)) for j in range(len(K)))
res=[]
for K in [(1,),(1,1),(1,2),(1,2,3),(1,1,2),(1,1,1)]:
    low=[min(price(0,2,0,K,g) for g in product(range(-n,n+1),repeat=len(K))) for n in (1,2,3,4)]
    some=any(other(a,b) for a in K for b in K); assert (low==[0]*4)!=some; res.append((K,low))
    print('readings that mean',K,'| least price, gaps up to 1, 2, 3, 4:',low)
out['least']=res
# 3. what puts a floor in: a gap costs a by itself. Two others, b together: floor just if |b| <= a
for a in range(0,4):
    fl=[b for b in range(-5,6) if min(price(a,b,0,(1,2),g) for g in product(range(-6,7),repeat=2))>=0]; assert fl==list(range(-a,a+1)); print('a gap by itself costs',a,'| floor just for b in',fl)
json.dump(out,open('data.json','w'),indent=1)
