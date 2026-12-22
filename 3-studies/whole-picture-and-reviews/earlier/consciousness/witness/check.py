"""Exact history checks and calls to the sibling Obelisk Local CLI."""
from pathlib import Path
from itertools import combinations,product
from functools import reduce
from collections import Counter,deque
import sys,json,subprocess
assert __debug__
here=Path(__file__).resolve().parent
sys.path.insert(0,str(here.parent/'execution'))
from verify import A,B,C,D,d,e,j,test,turn,run,T,name,apply,close
h=j^e
K=D^d
S=(A,B,C,K)
states=[n for n in range(32) if n!=d]
def orbit(menu):
    # Pull the final question back through the program.
    seen={j:()};queue=deque([j])
    while queue:
        x=queue.popleft()
        for a in menu:
            y=T[a][x]
            if y not in seen:
                seen[y]=(a,)+seen[x]
                queue.append(y)
    return seen
def match(axes,want=h):
    for n in range(1,len(axes)+1):
        for indices in combinations(range(len(axes)),n):
            if reduce(int.__xor__,(axes[i] for i in indices))&47==want:return indices
def views(w):
    return [run(w[:i][::-1],j) for i in range(len(w)+1)]
def first(menu,want=h):
    for k in range(6):
        choices=[]
        for w in product(menu,repeat=k):
            subset=match(views(w),want)
            if subset is not None:choices.append((w,subset))
        if choices:return choices
def replies(x,w):
    out=[test(j,x)]
    for a in w:
        x=turn(a,x)
        out.append(test(j,x))
    return out
print("Minimum single extra control study. K = D+d. Order of program is left to right.")
hist=Counter()
for q in range(1,64):
    obs=orbit(S+(q,))
    assert all(test(j,run(w,x))==test(r,x) for r,w in obs.items() for x in states)
    # All single-read responses are nonconstant linear on the five-bit space.
    assert all(r&47 not in (h,0) for r in obs)
    can=any(r&e for r in obs)
    assert can==(bool(q&e) and q not in (h,h^d))
    if not can:
        hist['closed']+=1
        continue
    m=match(list(obs))
    assert len(m) in (2,3)
    best=first(S+(q,))
    w,subset=best[0]
    assert all(reduce(int.__xor__,[replies(x,w)[i] for i in subset])==test(h,x) for x in states)
    hist[len(w),len(m)]+=1
    if q==e:
        assert best==[((K,e,K),(0,1,3))]
        assert first(S+(q,),e)==[((K,e,K),(1,3))]
        assert len(m)==3 and len(obs)==15
        print("Register e, orbit size",len(obs),"unique shortest program",best,
              "and no two readings suffice.")
print("Nonzero candidates by (minimum turns for a fixed trajectory, minimum readings):",dict(hist))
assert hist['closed']==33
assert all(test(j,run((D^e,D),x))==test(h,x) for x in range(64))
assert all(test(h,x)==test(h,turn(q,x)) and test(e,x)==test(e,turn(q,x))^
           (test(j,x)^test(j,turn(q,x))) for q in S for x in states)
print("Two new controls, one final reading verified on all 64 labels.")
echo=(K,e,K)
assert sum((x^d) in states for x in states)==30
assert all(run(echo*2,x)==x for x in range(64))
for x in (A,A^d):
    r=replies(x,echo)
    print("Start",name(x),"answers",r,"change",r[1]^r[3],"past",r[0]^r[1]^r[3])
# Exact Obelisk Local recovery calls on actual rows, including nonlinear decoders.
art={}
def assess(title,records,targets,cols=()):
    req={'tool':'recovery','input':{'records':records,'targets':targets}}
    if cols:req['input']['probes']=cols
    kit=here.parents[1]/'obelisk-local'/'obelisk'
    data=json.loads(subprocess.run([kit,'run'],input=json.dumps(req),text=True,
        capture_output=True,check=True,cwd='/').stdout)
    art[title]={'request':req,'response':data}
    print('Obelisk',title, data['verdict'],'cases',len(records),'ambiguous',data['ambiguous_records'],
          'minimum probes',data.get('probe_search',{}).get('minimum'))
    return data
old=[test(h,x) for x in states]
orig=assess('ordinary profiles',[[test(x,y) for y in states] for x in states],old)
assert orig['ambiguous_records']==15
signals=list(map(list,zip(*(replies(x,echo) for x in states))))
assert assess('read the past',[0]*31,old,signals)['probe_search']['minimum']==3
assert assess('read the change',[0]*31,[test(e,x) for x in states],signals)['probe_search']['minimum']==2
assert assess('signal alone',[s[-1] for s in map(lambda x:replies(x,echo),states)],old)['verdict']=='collision'
assert assess('returned or never moved',[run((A,A),A),run((K,K),A)],[0,1])['verdict']=='collision'
assert assess('corruption or valid',[x for x in states]+[x^d for x in states],[0]*31+[1]*31)['ambiguous_records']==30
(here/'recovery.json').write_text(json.dumps(art,indent=2)+'\n')
# Dynamic closure of all sources and named words through each finite horizon.
for limit in (1,2,3,4,8,16,32,64):
    N=limit+1
    def step(a,x,c):
        y=turn(a,x)
        return y,(c+(test(j,x)^test(j,y)))%N
    assert all(len({step(a,x,c) for x in range(16) for c in range(N)})==16*N for a in (A,B,C,D))
    r={(x,0,False,test(j,x)) for x in range(16)}
    for i in range(limit):
        r={(y,k,changed or test(j,x)!=test(j,y),p)
           for x,c,changed,p in r for a in (A,B,C,D) for y,k in (step(a,x,c),)}
        assert all(bool(k)==changed and p==test(j,y)^(k&1) for y,k,changed,p in r)
    assert {k for y,k,changed,p in r if y==A}==set(range(N))
    print('Horizon',limit,'all bounded trials passed with',N,'auxiliary states.')
