"""Time order, carried questions, exact trials. No third-party packages."""
from itertools import combinations, permutations, product
from pathlib import Path
from collections import Counter,deque
import json, sys, subprocess
assert __debug__
here=Path(__file__).resolve().parent
sys.path.insert(0,str(here.parent/'execution'))
from verify import A,B,C,D,d,e,j,test,turn,run,name,T,wt
K=D^d
h=j^e
axes=(A,B,C,K,e)
states=tuple(x for x in range(32) if x!=d)
edges=((0,1),(0,2),(0,3),(0,4),(4,5))
names='ABCKe'
swap=dict(zip(names,edges))
q=dict(zip(names,axes))
pairs=list(combinations(range(6),2))
bit={p:1<<i for i,p in enumerate(pairs)}
def carried(z):
    a,b,c,f,g,t=[int(bool(z&x)) for x in (A,B,C,D,d,e)]
    k=g^f
    return (a^b^c^f,a,b,c,f^t,t^k,k,0)
def move(s,t):
    x,y=swap[t]
    s=list(s)
    s[x],s[y]=s[y],s[x]
    return tuple(s)
def watched(s):return tuple(sorted(s[4:6]))
def readings(w,z):
    values=[test(j,z)]
    for a in w:
        z=T[q[a]][z]
        values.append(test(j,z))
    return values
def trace(w):
    s=tuple(range(6));out=[watched(s)]
    for a in w:
        s=move(s,a)
        if a=='K':out.append(watched(s))
    return out
def signature(w):
    return sum(bit[p] for p in set(trace(w)))
def periodic(w):
    s=tuple(range(6));m=bit[watched(s)];rounds=0
    while True:
        rounds+=1
        for a in w:
            s=move(s,a)
            if a=='K':m |= bit[watched(s)]
        if s==tuple(range(6)):return m,rounds

def cut(c):
    return sum(bit[i,k] for i,k in pairs if (c>>i^c>>k)&1)
odd={cut(c) for c in range(64) if wt(c)%2}
def recovers(mask):return all(mask&c!=mask for c in odd)
def encounter(mask):return bool(mask&~cut(32))
def first_hit(w):
    odd=False
    for i,a in enumerate(w,1):
        if a=='e':odd=not odd
        if a=='K' and odd:return i
    return None
def cls(m):
    return 'recall' if recovers(m) else ('effect only' if encounter(m) else 'blind')

def run_study():
    assert len(set(carried(x) for x in range(64)))==64
    for z in range(64):
        r=carried(z)
        assert test(h,z)==sum(r[:6])%2==r[6]^r[7]
        assert test(j,z)==test(h,z)^r[4]^r[5]
        for a in names:
            i,k=swap[a]
            s=list(r);s[i],s[k]=s[k],s[i]
            assert tuple(s)==carried(turn(q[a],z))
    print('Six moving slots and two fixed slots agree on every charge and generator.')
    # Compare all observation panels directly against conflicting raw endpoint pairs.
    collisions=set()
    for x,y in combinations(states,2):
        if test(h,x)==test(h,y):continue
        slots=carried(x^y)
        matches=sum(bit[i,k] for i,k in pairs if slots[i]!=slots[k])
        collisions.add(matches)
    assert collisions==odd and len(odd)==16
    bad=set()
    for c in collisions:
        m=c
        while m:
            bad.add(m);m=(m-1)&c
        bad.add(0)
    rows=Counter()
    for m in range(1<<15):
        assert recovers(m)==(m not in bad)
        rows[wt(m),cls(m)]+=1
    print("All 32768 pair panels checked against raw endpoint collisions.")
    for k in range(16):
        print("pairs",k,*[(s,rows[k,s]) for s in ('blind','effect only','recall')])
    assert max(wt(m) for m in bad)==9 and max(wt(m) for m in range(32768) if not encounter(m))==5
    assert rows[9,'effect only']==10
    # Realize a saturated 3 by 3 cut in one walk and take one more contact.
    target=cut(0b010011)
    assert target & bit[4,5]
    initial=(tuple(range(6)),bit[4,5])
    todo=deque([initial]);paths={initial:''}
    while todo:
        s,m=todo.popleft();w=paths[s,m]
        if m==target:break
        for a in names:
            t=move(s,a)
            n=m|bit[watched(t)]
            if n&target==n and (t,n) not in paths:
                paths[t,n]=w+a;todo.append((t,n))
    assert signature(w)==target
    plus=next(w+''.join(tail) for n in range(1,5) for tail in product(names,repeat=n)
              if recovers(signature(w+''.join(tail))))
    assert wt(signature(plus))==10
    print("Sharp walk",w,trace(w),"then",plus[len(w):],trace(plus)[-1])
    assert wt(signature('KAKBKCK'))==5 and not encounter(signature('KAKBKCK'))
    rounds=[''.join(t) for t in permutations(names)]
    counts=Counter()
    for w in rounds:
        m,n=periodic(w)
        assert n==6 and wt(m)==6 and cls(m)=='effect only'
        assert all(sum(bool(m&bit[p]) for p in pairs if i in p)==2 for i in range(6))
        counts[first_hit(w*2)]+=1
    print('All 120 fixed sweeps. First hit by step:',sorted(counts.items()))
    assert max(counts)==9
    totals=Counter()
    for w,z in product(rounds,repeat=2):
        m,n=periodic(w+z)
        totals[cls(m)]+=1
        assert encounter(m)==(first_hit((w+z)*n)!=None)
        assert (not encounter(m))==(w.index('K')<w.index('e') and z.index('e')<z.index('K'))
    assert totals=={'blind':3600,'effect only':5184,'recall':5616}
    print("All 14400 two-sweep schedules, repeated indefinitely:",dict(totals))
    for L in range(1,13):
        keep=[s for s in product((0,1),repeat=L)
              if first_hit(''.join(('Ke','eK')[a] for a in s)) is None]
        assert keep==[tuple(i%2 for i in range(L))]
    print("Unique avoiding relative order at every length 1 through 12.")

    # Validate representative schedules with Obelisk's native exact recovery.
    kit=here.parents[1]/'obelisk-local'/'obelisk'
    evidence={}
    for key,period,word in [
        ('blind','ABCKeAeBKC',None),('effect only','ABCKe',None),
        ('recall',None,'KeK'),('nine',None,plus[:-1]),('ten',None,plus)]:
        if period is not None:word=period*periodic(period)[1]
        observations=[readings(word,x) for x in states]
        req={'tool':'recovery','input':{'records':observations,'targets':[test(h,x) for x in states]}}
        ans=json.loads(subprocess.run([kit,'run'],input=json.dumps(req),text=True,
              capture_output=True,check=True,cwd='/').stdout)
        status=cls(signature(word))
        assert status=={'nine':'effect only','ten':'recall'}.get(key,key)
        assert (ans['verdict']=='recovers')==(status=='recall')
        assert (readings(word,A)!=readings(word,A^d))==encounter(signature(word))
        print(key,word,ans['verdict'],'records',ans['distinct_records'],'ambiguous',ans['ambiguous_records'])
        evidence[key]=dict(word=word,request=req,response=ans)
    (here/'recovery.json').write_text(json.dumps(evidence,indent=2)+'\n')
if __name__=='__main__':run_study()
