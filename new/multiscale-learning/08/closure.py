"""Independent nearest-ball, local incidence, tour and interrupted-write checks."""
from itertools import combinations,product
from collections import Counter,defaultdict
from functools import reduce
from operator import xor,or_
import json,subprocess
from pathlib import Path
cols=[1,2,3,5,6,7,4]
lines=[sum(1<<i for i in t) for t in combinations(range(7),3) if not reduce(xor,(cols[i] for i in t))]
def word(m):return sum(((m&v).bit_count()%2)<<i for i,v in enumerate(cols))
legal={word(m):name for m,name in enumerate(['E','P1','P0',None,'F01','F11','F00','F10']) if name}
def ball(w):
    return next((v for v in legal if (v^w).bit_count()<=1),None)
def local(w):
    bad=[i for i,h in enumerate(lines) if (w&h).bit_count()%2]
    hit=sum(1<<i for i in range(7) if all(j in bad for j,h in enumerate(lines) if h>>i&1))
    return bad,hit
def step(w,x=0,y=0,t=0,auto=True):
    n=w&1
    if legal[w][0]=='P':return word(4+n+2*(1 if auto else 1^n^t))
    p=1-n if auto else x*y
    return word(2-p)
def waves(w,v,a):
    first=w^v
    mid=w^(first&(w^a))
    last=mid^v
    assert last&~first==0 and mid^(last&(mid^a^127))==v
    return first,last
def replay():
    src=Path('Lift.obl').read_text().split('read unit')[0].splitlines()
    vals=json.loads(subprocess.check_output(['obelisk-lang','run','Lift.obl']))['payload']['result']['values']
    first=src[:4]
    # Keep only the DD turns before the next native word.
    names=[l.split()[0] for l in src[4:] if ' = compare(' in l][:40]
    first+=src[4:next(i for i,l in enumerate(src) if l.startswith(names[-1]+' = '))+1]
    checks=['read unit = [1]']
    def plus(a,b):
        v='a'+str(len(first))
        first.append(f'{v} = other({a},{b})')
        return v
    def check(a,v):
        k='r'+str(len(checks))
        checks.extend([f'read {k} = [{a}]',f'prove force(unit,1,{k},{v})'])
    for j in range(8):
        x,y,t,d,r=names[5*j:5*j+5]
        assert [vals[k] for k in (x,y,t)]==list(map(int,f'{j:03b}'))
        n=plus(t,d)
        check(n,vals[x]*vals[y])
        for h in [0,1]:
            b=plus(1,d if h else n)
            c=plus(n,b)
            bits=[n,b,c,plus(n,h),plus(b,h),plus(c,h),h]
            m=vals[x]*vals[y]+2*(1^(vals[d] if h else vals[x]*vals[y]))+4*h
            for i,v in enumerate(bits):check(plus(v,0),word(m)>>i&1)
            if h:check(plus(c,1),vals[r])
    for w in range(128):
        for i,h in enumerate(lines):
            a=0
            for k in range(7):
                if h>>k&1:a=plus(a,w>>k&1)
            check(a,int(i in local(w)[0]))
    checks.append('refute force(unit,1,r1,1)')
    p=Path('Stars.obl')
    p.write_text('\n'.join(first+checks)+'\n')
    got=json.loads(subprocess.check_output(['obelisk-lang','run',p]))['payload']['result']
    assert got['all_satisfied'] and len(got['judgments'])==len(checks)//2
    return len(got['judgments'])
def main():
    dist=Counter()
    for w in range(128):
        bad,h=local(w)
        dist[len(bad),h.bit_count()]+=1
        v=w^h
        assert (v if h.bit_count()<=1 and v in legal else None)==ball(w)
    for v in legal:
        for i in range(7):
            assert ball(v^(1<<i))==v
            for j in range(i):assert ball(v^(1<<i)^(1<<j)) is None
    assert ball(13)==45
    collisions=[]
    for i in range(7):
        for missing,l in enumerate(lines):
            if not l>>i&1:continue
            keep=[h for h in lines if h!=l and h>>i&1]
            double=sum((h^(1<<i))&-(h^(1<<i)) for h in keep)
            assert double.bit_count()==2 and all((h&double).bit_count()==1 for h in keep)
            assert not local(double)[1]
            collisions.append([i,missing,double])
    pairs={tuple(sorted([v,step(v,x,y,t,False)])) for v in legal for x,y,t in product([0,1],repeat=3)}
    assert len(pairs)==10
    mid=defaultdict(list)
    endpoints=Counter()
    for a,b in sorted(pairs):
        assert (a^b).bit_count()==4
        for mask in range(128):
            if mask&~(a^b):continue
            w=a^mask
            v=ball(w)
            assert v==(a if mask.bit_count()<2 else b if mask.bit_count()>2 else None)
            endpoints[str(mask.bit_count())]+=1
            if v is None:mid[w].append({a,b})
    for edges in mid.values():assert set.intersection(*edges)
    periods=Counter()
    for v in legal:
        trace=[v]
        for _ in range(5):trace.append(step(trace[-1]))
        assert trace[1]==trace[5]
        for a in range(128):
            pulses=[waves(w,u,a) for w,u in zip(trace[1:5],trace[2:])]
            assert all(reduce(or_,q)==127 for q in zip(*pulses))
            assert sum(p.bit_count() for pair in pulses for p in pair)==24
    for length in range(1,5):
        for lap in product(legal,repeat=length):
            edges=list(zip(lap,lap[1:]+lap[:1]))
            if all(any(step(a,x,1,t,False)==b for x,t in product(range(2),repeat=2)) for a,b in edges):
                if reduce(or_,(a^b for a,b in edges))==127:periods[length]+=1
    assert min(periods)==4
    # Need k local lines to separate a one-upset repair from a forbidden double.
    # Minimax radius of a binary answer given k failure flags per point.
    risks=[]
    for k in range(4):
        views=defaultdict(set)
        for w in range(128):
            if w.bit_count()<=2:
                obs=tuple((w&h).bit_count()%2 for h in [l for l in lines if l&1][:k])
                views[obs].add(int(w==1))
        risks.append(.5*max(max(a)-min(a) for a in views.values()))
    print(json.dumps(dict(judgments=replay(),labels=legal,lines=lines,classes={str(k):v for k,v in sorted(dist.items())},
        missing_line_collisions=collisions,local_radius=risks,partial_subsets=endpoints,
        midpoint_degree=Counter(map(len,mid.values())),shared_example=next([w,list(map(sorted,e))] for w,e in mid.items() if len(e)>1),
        shortest_full_tours=periods,lap=trace[1:],orientation_laps=896),indent=2))
if __name__=='__main__':main()
