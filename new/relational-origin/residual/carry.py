"""A live two-position realization of the transported refusal. No auxiliary payload slot."""
import sys,json
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parents[1]/'refusal'))
from law import *
from itertools import permutations
from math import comb,factorial

def dot(u,v):return B[u[0]][v[0]]
def turn(a,x):return x^a*B[a][x]
def bitrow(x):return [B[h][x] for h in H[:4]]
def support(x):
    h=bitrow(x);center=sum(h)%2
    return ([0] if center else [])+[i+1 for i,c in enumerate(h)if c!=center]
def mark():return [100]+[100^i for i in H[:4]]
def idx(l):return mark().index(l)
def swap(k,i):return i+1 if not k else (0 if k==i+1 else k)
def port(t):return [pin(t)[0].index(x)for x in H]
def literal(a):return (-1 if a[1]&1 else 1)*a[0]
def path(u,ops,acts):
    for i in ops:
        assert dot(u,acts[i])
        u=mul(u,acts[i])
    return u

def bridge(a,src,dest,k,packing=False):
    """Alternating positive order on exactly the differing leaves.
    The sign correction is the swap of two same-side choices, never a sign write."""
    p=support(src[0]);z=support(dest[0])
    assert len(p)==len(z)==2 and not set(p)&set(z) and set(p+z)==set(range(5))-{k}
    left=[i-1 for i in p if i];right=[i-1 for i in z if i]
    if 0 in p:left,right=right,left
    route=[left[0],right[0],left[1]]+right[1:]
    # The installed relation ABCD = -Q fixes the route parity without a sign read.
    parity=1^(k&1)^int(packing and k!=0)
    assert parity==int(path(src,route,a)!=dest)^signs(route)
    if signs(route)!=parity:
        route[0],route[2]=route[2],route[0]
    assert path(src,route,a)==dest
    return route

def carry(t,history):
    u=start(t);ids=port(t);q=ids[4];a=[u[i]for i in ids]
    assert all(mul(g,g)==(0,0) for g in a)
    assert mul(mul(mul(mul(a[0],a[1]),a[2]),a[3]),a[4])==(0,ALL)
    def op(i,j):nonlocal u;u=trace(u,[(ids[i],j)])
    for i in history[:4]:op(i,X)
    entry=u[:];assert not dot(u[X],u[q])
    m=u[X];l=u[q]
    pack=bridge(a,m,mul(inv(l),m),0)
    for i in pack:op(i,X)
    assert mul(u[q],u[X])==m
    def shot():
        assert u[q]==l and mul(u[q],u[X])==m and not dot(u[q],u[X])
        p=support(m[0]);f=support(u[X][0]);k=idx(l[0])
        assert len(p)==len(f)==2 and sorted(p+f+[k])==list(range(5))
        assert l==(mul(a[4],a[k-1]) if k else a[4])
        return dict(x=literal(m),l=literal(l),r=literal(u[X]),p=p,k=k,f=f)
    cuts=[shot()];routes=[];physical=[(ids[i],X)for i in pack]
    for i in history[4:]:
        before=idx(l[0])
        h=dot(l,a[i]);d=dot(u[X],a[i])
        assert h^d and dot(m,a[i])
        j=q if h else X
        op(i,j);physical.append((ids[i],j))
        if h:l=mul(l,a[i])
        m=mul(m,a[i])
        assert idx(l[0])==swap(before,i)
        routes.append("L" if h else "R");cuts.append(shot())
    packed=u[:]
    rem=idx(l[0]);unpack=bridge(a,u[X],m,rem)
    for i in unpack:op(i,X);physical.append((ids[i],X))
    assert u[q]==l and u[X]==m
    exposed=u[:]
    # A real resident-to-resident use of the transported role can be offered NOW.
    # Each enabled probe is a separate reversible excursion on the existing bank.
    reply=[]
    for j in (ids[1],ids[3]):
        h=dot(packed[q],packed[j]);reply.append(h)
        if h:
            out=trace(packed,[(q,j)])
            assert out[j]!=packed[j] and trace(out,[(q,j)],1)==packed
            assert trace(packed,[(q,j)]*4)==packed
    assert reply=={100:[1,1],4:[1,0],7:[0,1]}[l[0]]
    # Undo all the way to before packing, retaining the named command list as test input.
    assert trace(u,physical[::-1])==entry
    # Distinct forward release, not silently treated as an injective reset.
    if rem:op(rem-1,q)
    ref=trace(entry,[(ids[i],X)for i in history[4:]])
    assert u==ref and u[X][0]==128 and entry[q]==u[q]
    assert len(pack)==4 and len(unpack)+int(bool(rem))==4
    return dict(entry=literal(entry[X]),pack=letters(pack),out=letters(unpack),
        release='ABCD'[rem-1]if rem else '',cuts=cuts,routes=''.join(routes),strict=history in STRICT,
        eps=signs(history)),(entry,packed,exposed,ref)

def audit_gate():
    data={}
    for t in ROSTER:
        data[t]={};fibre=defaultdict(set);strict=defaultdict(set);num=Counter()
        for w in WIDE:
            case,(entry,packed,exposed,ref)=carry(t,w)
            data[t][letters(w)]=case
            l=case['cuts'][-1]['l'];key=tuple(ref)
            fibre[key].add(abs(l))
            if w in STRICT:strict[key].add(abs(l))
            num[signs(w),abs(l)]+=1
        assert len(fibre)==len(strict)==2 and all(v=={4,7,100}for v in fibre.values())
        assert all(v=={4,7} for v in strict.values())
        print(t,'all 44 gates × 256 root sign choices, pack 4, route 4, expose + reset 4, exact reverse')
        print('signed bank fibres (inversion parity, transported grade)',sorted(num.items()))
        print('mirror',data[t]['ABCDDCBA'])
    save('atlas.json',json.dumps(data,separators=(',',':'))+'\n')

def graph(t):
    # Fresh search in actual grades and signs. Use no marker chart in the update.
    init=start(t);a=[init[i] for i in port(t)]
    seed=(init[X],a[4])
    seen={seed:""};queue=deque([seed]);edge={};configs=set()
    while queue:
        x,l=queue.popleft();z=(x,l)
        r=mul(inv(l),x)
        assert not dot(l,r) and mul(l,r)==x
        assert l==(a[4]if not idx(l[0]) else mul(a[4],a[idx(l[0])-1]))
        # At any cut of this orbit either factor can be decoded with fixed L.
        for src,dst in ((x,r),(r,x)):
            w=bridge(a,src,dst,idx(l[0]),packing=src==x);assert len(w)==4-int(l!=a[4])
            assert path(dst,w[::-1],a)==src
        for i,y in enumerate(a[:4]):
            h,d=dot(y,l),dot(y,r);configs.add((i,h,d))
            assert h^d==dot(y,x)
            if not h^d:continue
            dst=(mul(x,y),mul(l,y)if h else l)
            assert mul(dst[1],mul(r,y) if d else r)==dst[0]
            edge[z,i]=dst
            if dst not in seen:
                seen[dst]=seen[z]+'ABCD'[i];queue.append(dst)
    assert len(seen)==60 and len(edge)==144 and len(configs)==16
    assert all(edge[v,i]==u for (u,i),v in edge.items())
    by=defaultdict(list)
    for x,l in seen:by[x].append(l)
    assert len(by)==20 and all(len(s)==3 for s in by.values())
    # Independent refinement with only signed X and observable routing (which side wrote).
    color={z:z[0]for z in seen}
    sizes=[len(set(color.values()))]
    for _ in range(2):
        color={z:(z[0],tuple((dot(z[1],a[i]),color[edge[z,i]])if (z,i)in edge else None for i in range(4)))for z in seen}
        sizes.append(len(set(color.values())))
    assert sizes==[20,48,60],sizes
    print(t,'signed reachable states',len(seen),'directed hits',len(edge),'continuation refinement',sizes)
    # Starting at the very same returned X and Q, long versus short and all labels.
    d={seed:""}
    snap=[]
    for n in range(9):
        g=defaultdict(set)
        for (x,l),w in d.items():g[x].add(l[0])
        snap.append((max(map(len,g.values())),len(g[seed[0]])))
        d={edge[z,i]:v+'ABCD'[i] for z,v in d.items()for i in range(4)if(z,i)in edge}
    print('max marked fibre / signed return fibre at lengths 0..8',snap)
    assert next(i for i,p in enumerate(snap)if p[0]>1)==4 and next(i for i,p in enumerate(snap)if p[1]>1)==8
    # Three identical-count, even closed words give all three residuals.
    checks={}
    for w in ('ABCDDCBA','ABCDBADC','ADCBDABC'):
        z=seed
        for i in word(w):z=edge[z,i]
        assert z[0]==seed[0] and not signs(word(w))
        checks[w]=z[1][0]
    assert list(checks.values())==[100,7,4]
    print('same four actors each twice, identical signed returns',checks)
    return seen

if __name__=='__main__':
    audit_gate()
    for t in ROSTER:graph(t)
