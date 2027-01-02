"""Test each item of 'What it rests on', and the missing ones, on many starts (audit 4)."""
import random
from collections import Counter
from ind import par,other,prod,base,norm,dist,start,FAR
def sim(st,n,part,rule,keep='target',order=None,again=False,signs=True,eps=None,sched=None):
    """items as (meaning,sign,owner) counts.  order(p,q): perform the ordered pair or not.  keep: 'target','actor', or a function(actor,target,round)
    eps: replaces the sign of the trace of two standard words by eps[(p,q)] (any +-1 table)."""
    B0=Counter()
    for i,p in enumerate(st): B0[(p[:2],norm(p,rule),i)]+=1
    cur=Counter(B0)
    for t in range(n):
        new=Counter(cur if again else B0); L=list(cur.items())
        for (p,s,a),k in L:
            for (q,u,b),c in L:
                if not other(p,q): continue
                if order and not order(p,q): continue
                if eps: w=(p[0]^q[0],p[1]^q[1]); e=eps(p,q)
                else: v=prod(base(*p,0,rule),base(*q,0,rule),rule); w=v[:2]; e=norm(v,rule)
                kk=keep if isinstance(keep,str) else keep(p,q,t)
                new[(w,s*u*e,b if kk=='target' else a)]+=k*c
        cur=new
    o=Counter()
    for (p,s,b),k in cur.items():
        if b in part: o[p]+=(s if signs else 1)*k
    return {m:v for m,v in o.items() if v}
def test(name,maker,N=500,seed=5,r=(2,3,4),size=(4,7)):
    rnd=random.Random(seed); bad=Counter(); tot=Counter()
    for _ in range(N):
        rule=rnd.choice(('real','minus')); st=start(rnd,rnd.choice(r),rnd.randint(*size),rule); part=[0]; D=dist(st,part)
        if not any(d>=2 for d in D.values()): continue          # only starts with something reachable two or more links away
        kw=maker(rnd)
        for n in (1,2,3):
            keep=[i for i in range(len(st)) if D.get(i,FAR)<=n]
            if not any(i in D and D[i]>n for i in range(len(st))): continue
            tot[n]+=1; bad[n]+= sim(st,n,part,rule,**kw)!=sim([st[i] for i in keep],n,[keep.index(0)],rule,**kw)
    print(f'{name:58s}', '  '.join(f'round {n}: broken {bad[n]} of {tot[n]}' for n in sorted(tot)))
def rand_eps(rnd):
    T={}
    def eps(p,q):
        if (p,q) not in T: T[(p,q)]=rnd.choice((1,-1)); T[(q,p)]=-T[(p,q)]
        return T[(p,q)]
    return dict(eps=eps)
def rand_eps_free(rnd):
    T={}
    return dict(eps=lambda p,q: T.setdefault((p,q),rnd.choice((1,-1))))
def one_order(rnd):
    T={}
    return dict(order=lambda p,q: T.setdefault((min(p,q),max(p,q)),rnd.random()<.5)==(p<q))
def pair_keeper(rnd):
    T={}
    return dict(keep=lambda p,q,t: T.setdefault((p,q),rnd.choice(('target','actor'))))
def same_one(rnd):   # of the two, the same one keeps both orders
    T={}
    return dict(keep=lambda p,q,t: 'target' if T.setdefault((min(p,q),max(p,q)),rnd.random()<.5)==(p<q) else 'actor')
def round_keeper(rnd):
    c=[rnd.choice(('target','actor')) for _ in range(5)]
    return dict(keep=lambda p,q,t:c[t])
def some_pairs(rnd):  # both orders, but only some pairs of meanings allowed
    T={}
    return dict(order=lambda p,q: T.setdefault((min(p,q),max(p,q)),rnd.random()<.6))
for name,m in (('as claimed',lambda r:{}),('actor keeps',lambda r:dict(keep='actor')),('performed again each round',lambda r:dict(again=True)),
  ('again, and actor keeps',lambda r:dict(again=True,keep='actor')),('one order only, chosen per pair of meanings',one_order),('no signs',lambda r:dict(signs=False)),
  ('sign table random, but opposite for the two orders',rand_eps),('sign table random, no rule at all',rand_eps_free),
  ('keeper chosen per ordered pair of meanings',pair_keeper),('the same one of the two keeps both orders',same_one),('keeper changes from round to round',round_keeper),
  ('a law that performs only some pairs, both orders',some_pairs)):
    test(name,m)
