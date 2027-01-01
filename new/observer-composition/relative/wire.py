"""Unknown stable routing. Counts alone. All 56 ordered live contacts per token."""
from routing import *
import json
from functools import lru_cache
routes=list(itertools.permutations(range(8),2))
def step8(s,g):
 i,j=g
 t=list(s)
 if B(t[i],t[j]):t[j]^=t[i]
 return tuple(t)
def weight(s):return sum(B(x,y)for x,y in comb(s,2))
def wire(b):
    base=tuple(b);au=aut(b)
    alphabet='AXYD'+'BC'
    gold=tuple(ops[c] for c in alphabet)
    def image(h,p):return tuple((p[i],p[j])for i,j in h)
    orbit={image(gold,p)for p in au}
    @lru_cache(None)
    def reply(word):
        if not word:return base,weight(base)%4
        s=step8(reply(word[:-1])[0],word[-1])
        return s,weight(s)%4
    def resp(m,w):return reply(tuple(m[i]for i in w))[1]
    def residual(h,w):return resp(h,w)!=resp(gold,w)
    def words(d,n=6):return list(product(range(n),repeat=d))
    def extend(h):
        k=len(h)
        if k==6:
            yield h;return
        choices=(a1 if not k else routes)
        for r in choices:
            if residual(h+(r,),(k,)):continue
            if any(residual(h+(r,),w)for j in range(k)for w in [(k,j),(j,k)]):continue
            yield from extend(h+(r,))
    a1=[];seen=set()
    for r in routes:
        if r in seen:continue
        seen.update(image((r,),p)[0]for p in au);a1.append(r)
    H=list(extend(()))
    def expand(H):return {image(h,p) for h in H for p in au}
    mult={r:len({image((r,),p) for p in au}) for r in a1}
    count=lambda H:sum(mult[h[0]]for h in H)
    print('alphabet',alphabet,'depth 2',count(H),'first normalized',len(H),'gauge',len(orbit),flush=True)
    record=[count(H)]
    prev=[gold[:2]+(gold[1],)+gold[3:]];W=words(2)
    for depth in range(3,6):
        if count(H)==len(orbit):break
        W=words(depth)
        prev=H
        H=[h for h in H if all(not residual(h,w) for w in W)]
        print('depth',depth,count(H),'first normalized',len(H),flush=True)
        record.append(count(H))
    actual=expand(H)
    assert orbit==actual
    assert (record,len(orbit)) in [([48],48),([512,128],128)]
    if len(orbit)==128:
        extras=expand(prev)-orbit
        diff={''.join(alphabet[i]for i in w):frozenset(h for h in extras if residual(h,w))for w in W}
        assert max(map(len,diff.values()))==256 and diff['AYC']|diff['ADB']==extras
        print('Two depth-three challenges AYC and ADB exclude all 384. Maximum coverage by any single triple 256.')
    print('extra',next(iter(actual-orbit),None),flush=True)
    if actual==orbit:
        false=next(h for h in prev if h not in orbit)
        w=next(w for w in W if residual(false,w))
        print('last false witness',false,w,resp(false,w),resp(gold,w))
        return [record,len(orbit),false,''.join(alphabet[i]for i in w),resp(false,w),resp(gold,w)]
    return [record,len(orbit)]
if __name__=='__main__':
 for n,b in banks.items():print(n,wire(b))
