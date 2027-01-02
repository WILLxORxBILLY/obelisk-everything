# Exact checks beside Queue.lean, in separate code. One x and one y, unless said otherwise. Whole numbers and fractions only. Writes data.json.
import json
from fractions import Fraction as F
from functools import lru_cache
from collections import defaultdict
from pathlib import Path
H=Path(__file__).resolve().parent; x,y='x','y'
@lru_cache(None)
def kind(a): return {'x':1,'y':2}[a] if isinstance(a,str) else kind(a[0])^kind(a[1])
@lru_cache(None)
def depth(a): return 0 if isinstance(a,str) else 1+max(depth(a[0]),depth(a[1]))
@lru_cache(None)
def word(a):
    if isinstance(a,str): return 0,kind(a)
    (s,p),(t,q)=word(a[0]),word(a[1]); return s^t^(p>>1&1&q)^(p&q&1)^(p>>1&q>>1&1),p^q     # squares minus
@lru_cache(None)
def shape(a):                                  # names off, the later maker first; tuples compare as the rule does: () first, then the later ones, then the earlier ones
    if isinstance(a,str): return ()
    p,q=shape(a[0]),shape(a[1]); return (p,q) if p>=q else (q,p)
other=lambda a,b: kind(a)!=kind(b) and kind(a)*kind(b)!=0
LV=[[x,y]]
for _ in range(3): LV.append([x,y]+[(a,b) for a in LV[-1] for b in LV[-1] if other(a,b)])
# 1. every lawful record of up to 5 acts: who keeps what
n=dict(all=0,queue=0,step=0,own=0,both=0); odd=None
def ready(h):
    T=[x,y]+list(h); s=set(h); return [(a,b) for a in T for b in T if other(a,b) and (a,b) not in s]
def okstep(h,e): d=depth(e)-1; s=set(h); return all((a,b) in s for a in LV[max(d-1,0)] for b in LV[max(d-1,0)] if other(a,b) and max(depth(a),depth(b))<d)
def okown(h,e):
    s=set(h); u,v=e
    return all((u,w) in s for w in LV[max(depth(v)-1,0)] if depth(w)<depth(v) and other(u,w)) and all((v,w) in s for w in LV[max(depth(u)-1,0)] if depth(w)<depth(u) and other(v,w))
def go(h,q,st,ow,left):
    global odd
    n['all']+=1; n['queue']+=q; n['step']+=st; n['own']+=ow; n['both']+=st and ow
    assert not q or (st and ow)
    if not left: return
    R=ready(h); m=min(shape(a) for a in R)
    for e in R: go(h+(e,),q and shape(e)==m,st and okstep(h,e),ow and okown(h,e),left-1)
go((),True,True,True,5); print('1. lawful records of up to 5 acts:',n['all'],'| keep "first come, first served":',n['queue'],'| in step:',n['step'],'| own step:',n['own'],'| both of these:',n['both'],'| each that keeps the first keeps the other two')
# 2. where it asks for more than in step and own step together
done=[e for e in LV[2] if not isinstance(e,str)]; h=sorted(done,key=lambda a:(depth(a),shape(a)))
def both_ok(h,e): return okstep(h,e) and okown(h,e)
def first(h): R=ready(h); m=min(shape(a) for a in R); return [a for a in R if shape(a)==m]
while True:                                     # the same choice, as long as the two agree
    R=ready(h); A={e for e in R if both_ok(h,e)}; Q=set(first(h))
    if A!=Q: break
    h.append(sorted(Q,key=str)[0])
assert Q<A; print('2. the two agree for the first',len(h),'acts, on the run tried; then in step and own step allow',len(A),'acts and first come, first served only',len(Q))
u=next(e for e in done if depth(e)==2); v=next(e for e in done if depth(e)==2 and other(u,e)); k=h[:]
for p in (u,v):
    for w in LV[1]:
        if other(p,w):
            for e in ((p,w),(w,p)):
                if e not in k: assert both_ok(k,e); k.append(e)
assert both_ok(k,(u,v)) and (u,v) not in first(k); print('2. a record of',len(k),'acts: two of the third round may meet by in step and own step, and not by first come, first served, for other things have not met the less deep yet')
# 3. how early is a minus there: two acts
for e1 in ((x,y),(y,x)):
    R=ready((e1,)); m=min(shape(a) for a in R); nxt=[a for a in R if shape(a)==m]; assert nxt==[(e1[1],e1[0])] and word(nxt[0])[0]!=word(e1)[0]
print('3. after the first act the only act that may come is its turned round; the two mean the same and have opposite words')
# 4. inside a level any order is free: how far can the share of x + y swing, round by round
cnt={1:0,2:0,3:0}
for a in (x,y): cnt[kind(a)]+=1
rounds=[]
for r in range(1,4):
    lev=defaultdict(lambda:{1:0,2:0,3:0})
    for a in LV[r]:
        if depth(a)==r: lev[shape(a)][kind(a)]+=1
    lo,hi=F(1),F(0); big=0
    for s in sorted(lev):
        c=lev[s]; t=sum(cnt.values()); z=c[3]; rest=c[1]+c[2]; big=max(big,F(z+rest,t))
        for v in (F(cnt[3],t),F(cnt[3]+z,t+z),F(cnt[3],t+rest),F(cnt[3]+z,t+z+rest)): lo,hi=min(lo,v),max(hi,v)
        for k in cnt: cnt[k]+=c[k]
    rounds.append(dict(round=r,levels=len(lev),low=float(lo),high=float(hi),biggest=float(big),total=sum(cnt.values()),end=float(F(cnt[3],sum(cnt.values())))))
    print('4. round',r,': levels',len(lev),'| share of x + y free between',round(float(lo),3),'and',round(float(hi),3),'| largest level, beside all before it',round(float(big),2),'| at the end',cnt[3],'of',sum(cnt.values()))
(H/'data.json').write_text(json.dumps(dict(n=n,rounds=rounds),separators=(',',':'))+'\n')
