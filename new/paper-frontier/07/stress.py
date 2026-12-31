"""Exact support/price tests plus high-precision asymptotic and finite stress tests."""
import itertools as it, math, json, random, re
from pathlib import Path
from collections import Counter
import mpmath as mp
assert __debug__
rng=random.Random(7301)
out={}
def perms(w):return list(it.permutations(w))
def val(rows):
    q={0:1}
    for row in rows:
        nxt=Counter()
        for j,x in enumerate(row):
            if x:
                for mask,t in q.items():
                    if not (mask>>j)&1:nxt[mask|(1<<j)]+=t*x
        q=nxt
    return q.get((1<<len(rows))-1,0)
def price(row):
    a,b,c=sorted(row,reverse=True)
    S=a*a+b*b+c*c
    L=a**3+b**3+c**3+3*a*b*c
    M=L+(b-c)**2*(a-b-c)
    return S**3,L*L,M*M
wins={}
for w in it.combinations_with_replacement(range(18),3):
    s,l,m=price(w)
    V=perms(w)
    assert max(sum(w[i]*u[j]*v[k] for i,j,k in perms(range(3))) for u,v in it.product(V,repeat=2))**2==max(l,m)
    wins[w]=(s,l,m)
out['triple_rows']=len(wins)
worlds=[(1,1,1),(3,3,1),(4,2,1),(5,2,1),(5,3,1),(5,5,2)]
bits=[(l>=s,m>=s,m>l,max(l,m)>=s,m>l and m>=s) for s,l,m in map(price,worlds)]
assert len(set(t[:3] for t in bits))==6
text=Path('Price.obl').read_text()
for name,col in zip(('latin','second','larger','small','useSecond'),zip(*bits)):
    assert json.loads(re.search('read '+name+' = (.*)',text)[1])==list(col)
out['native_worlds']=worlds
# Include all possible column-degree imbalances. Normalize only by first-row permutation.
for w in [(2,2,1),(4,2,1),(5,2,1),(11,2,1),(3,3,1)]:
    V=sorted(set(perms((*w,0))))
    best=max(val([V[0],*rows]) for rows in it.product(V,repeat=3))
    assert best**6<=max(price(w))**4
    out[str(w)]=[len(V)**3,best]
def order(rows,side):

    ans=[]
    while side:
        for i in range(len(rows)):
            if (side>>i)&1 and not (rows[i]&side&~(1<<i)):
                ans.append(i)

                side^=1<<i
                break
        else:return None
    return ans
# Search for fresh columns directly, independent of both the matching and Brooks.
def peel(rows,side):
    ans=[]
    while side:
        for i in range(len(rows)):
            if (side>>i)&1 and rows[i]&~sum_union(rows,side^(1<<i)):
                ans.append(i)
                side^=1<<i
                break
        else:return None
    return ans[::-1]
def sum_union(rows,mask):
    u=0
    while mask:
        i=mask&-mask
        u|=rows[i.bit_length()-1]
        mask-=i
    return u
def find(rows,test):
    allbits=(1<<len(rows))-1
    for s in range((allbits+1)//2):
        a=test(rows,s)
        if a is not None:
            b=test(rows,allbits^s)
            if b is not None:return a,b
def vector(W,order):
    v={0:1}
    prev=0
    for i in order:
        mask=sum(1<<j for j,x in enumerate(W[i]) if x)
        assert mask&~prev
        prev|=mask
        nxt=Counter()
        for s,x in v.items():
            for j,y in enumerate(W[i]):
                if y and not (s>>j)&1:nxt[s|1<<j]+=x*y
        assert sum(x*x for x in nxt.values())<=sum(x*x for x in v.values())*sum(x*x for x in W[i])
        v=nxt
    return v
for n in range(1,6):
    cases=[[m for m in range(1<<n) if (m>>i)&1 and m.bit_count()<=3] for i in range(n)]
    total=obs=verified=0
    for rows in it.product(*cases):
        total+=1
        bad=any(rows.count(r)==3 for r in rows)
        ans=find(rows,peel)
        assert (ans is None)==bad
        obs+=bad
        if ans and (n<5 or total%79==0):
            W=[[rng.randrange(1,100)**3 if r>>j&1 else 0 for j in range(n)] for r in rows]
            v,u=(vector(W,a) for a in ans)
            assert sum(x*u.get(((1<<n)-1)^s,0) for s,x in v.items())==val(W)
            verified+=1
    out['support'+str(n)]=[total,obs,verified]
for n in range(5,14,2):
    r=[sum(1<<((i+d)%n) for d in (-1,0,1)) for i in range(n)]
    assert find(r,order) is None
    shifted=[sum(1<<((i+d)%n) for d in (-2,-1,0)) for i in range(n)]
    assert find(shifted,order)
out['odd_cycles']=[5,7,9,11,13]

mp.mp.dps=92
F=mp.mpf
def f(x):return (1-x)*mp.log1p(-x) if x!=1 else F(0)
def phi(u):return (f(-u)+f(u))*F(".5")
def cost(u,v):return phi(u)+phi(v)-mp.log1p(u*v)
def optimum(u):
    v=mp.findroot(lambda v:mp.atanh(v)-u/(1+u*v),(0,u))
    return cost(u,v)
# Find the exact maximum number of good blocks by independent subset search.
def pack(W,d,t):
    n=len(W)
    cand=[((1<<i)|(1<<j),(1<<k)|(1<<l)) for i,j in it.combinations(range(n),2)
          for k,l in it.combinations(range(n),2)
          if all(abs(2*W[r][s]-d)<=2*d*t for r in (i,j) for s in (k,l))]
    assert n<=5
    if any(not(a&b or c&e) for (a,c),(b,e) in it.combinations(cand,2)):return 2
    return int(bool(cand))
t=F(1)/32
G=optimum(2*t)
def compositions(n,m):
    if n==1:yield (m,);return
    for i in range(m+1):
        for v in compositions(n-1,m-i):yield (i,*v)
for n,d in [(2,128),(3,6),(4,3),(4,4)]:
    rows=list(compositions(n,d))
    rowcost={r:sum(f(F(a)/d) for a in r)+mp.log(2)/2+mp.log(d) for r in rows}
    count=0
    for W in it.combinations_with_replacement(rows,n):
        p=val(W)
        if p==0:continue
        count+=1
        D=sum(rowcost[r] for r in W)-mp.log(p)
        assert D+F('1e-79')>=(F(n)/2-pack(W,d,t))*G
    out['finite'+str((n,d))]=count
for u in [F(10)**(-i) for i in range(1,11)]:
    cost0=optimum(u)
    assert 0<cost0<cost(u,u)
    assert abs((cost0-F(2)/3*u**4)/u**6+F(52)/45)<6*u*u
out['asymptotic_Q4']='10 powers'
for k in (2,3,4,8,16,128):
    m=F(1)/k
    c=1+mp.log1p(-m)
    for i in range(4,13):
        h=F(10)**(-i)
        loss=f(m-h)-f(m)+f(h)-mp.log((1-h)**2+h*h)/2
        assert abs(loss/h-c)<3*h
    if k<=4:
        d=101*k
        W=[[101*int(i//k==j//k) for j in range(2*k)] for i in range(2*k)]
        den=val(W)
        for i in (0,k): W[i][i]-=1;W[i][k-i]+=1
        assert val(W)*d*d==den*((d-1)**2+1)
out['cap_limits']=54
# Diffuse uniform tail: exact block counts of Bernoulli subsets aggregated
# via integral of t^(j-1)(1-t)^(n-j) = 1/(j binomial(n,j)).
def L(k,n,y):
    ans=F(0)
    for i in range(k+1):
        for j in range(n+1):
            p=(1-y)*i/k+(y*j/n if n else 0)
            if p:ans-=p*mp.log(p)*math.comb(k,i)*math.comb(n,j)/((i+j)*math.comb(k+n,i+j))
    return ans
for k in [2,3]:
    for n in [1,8,128]:
        for i in [2,6,16]:
            d=F(10)**(-i)
            for y in [d**2,d**(1+F(1)/k),d,mp.sqrt(d)]:
                gap=L(k,n,y)-(1-y)*L(k,0,F(0))-y*L(n,0,F(0))
                assert gap>=y*mp.log(1/y)/(k+1)-F('1e-76')
out['diffuse']=72
print(json.dumps(out,indent=2))
