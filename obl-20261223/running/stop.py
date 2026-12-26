#!/usr/bin/env python3
"""Agent-written, 2026-12-26. Do they stop too soon? Compare each end with what the group could settle if all were told.

    python3 -I obl-20261223/running/stop.py COMPILER [groups] [seed]

Together: those joined by ports, one way or through others. Worked out here in plain code, which no runner sees.
"""
import importlib.util,itertools,os,random,sys
from concurrent.futures import ThreadPoolExecutor
H=os.path.dirname(os.path.abspath(__file__)); a=sys.argv[:]; sys.argv=[a[0],a[1]]
sp=importlib.util.spec_from_file_location('live',H+'/live.py'); L=importlib.util.module_from_spec(sp); sp.loader.exec_module(L); P=L.R.P
G=int(a[2]) if len(a)>2 else 16; rnd=random.Random(int(a[3]) if len(a)>3 else 1)
ev=lambda q,m:eval(q,{'__builtins__':{},'other':lambda x,y:x^y,'change':lambda x,y:x&y,'unit':1,**{p:m>>i&1 for i,p in enumerate(P)}})
def together(who,ports):
    left=dict((w,{w}) for w in who)
    for _ in who:
        for h in ports.values():
            u=set().union(*(left[w] for w in h))
            for w in h: left[w]=u
    out={}
    for w in who:
        c=[m for m in range(16) if all(ev(q,m)==v for x in left[w] for q,v in who[x][0])]; s={ev(who[w][1],m) for m in c}; out[w]=s.pop() if len(s)==1 else 'free'
    return out
bad=[]
def ok(c,m): print(('  ok    ' if c else '  FAIL  ')+m); c or bad.append(m)
W=dict(p0=0,p1=1,p2=1,p3=0); val=lambda q:ev(q,sum(v<<i for i,v in enumerate(W.values()))); see=lambda *q:[(x,val(x)) for x in q]
two=dict(who={'A':(see('p1'),'p0'),'B':(see('other(p0, p1)'),'p3')},ports={'k':'AB'})
three=dict(who={'A':(see('p1'),'p0'),'B':(see('p2'),'p3'),'C':(see('other(other(p0, p1), p2)'),'p3')},ports={'k':'AC','j':'BC'})
def group():
    names='ABCD'[:rnd.randint(2,4)]; w=[rnd.randint(0,1) for _ in P]; v=lambda q:ev(q,sum(b<<i for i,b in enumerate(w)))
    def q(lo=1):
        s=rnd.sample(P,rnd.randint(lo,3)); r=s[0]
        for x in s[1:]: r=f'other({r}, {x})'
        return r
    who={x:([(e,v(e)) for e in (q(2) for _ in range(rnd.randint(1,2)))],rnd.choice(P)) for x in names}   # they hold how things compare, and ask for one thing
    return who,{f'k{i}':x+y for i,(x,y) in enumerate(itertools.combinations(names,2)) if rnd.random()<.75}
S=[group() for _ in range(G)]
def score(way):
    with ThreadPoolExecutor(4) as x: Z=list(x.map(lambda g:L.live(g[0],g[1],way=way)[0],S))
    short=tot=0; wrong=0
    for (who,ports),o in zip(S,Z):
        t=together(who,ports)
        for w in who: tot+=t[w]!='free'; short+=t[w]!='free' and o[w][0]=='free'; wrong+=o[w][0] not in('free',t[w])
    return tot,short,wrong
for way in ('all','turn'):
    print({'all':'\nEach asks its question, its parts, and what is asked of it','turn':'\nEach also turns every question by what it holds'}[way])
    a2=L.live(**two,way=way)[0]['A'][0]; a3=L.live(**three,way=way)[0]['A'][0]; tot,short,wrong=score(way)
    print(f'  two sides, together they have it: A ends {a2}. Three sides: A ends {a3}. (The answer is 0)')
    print(f'  {G} groups at random: of {tot} questions that together they can settle, {short} ended free')
    ok(wrong==0,'nothing false was taken')
    if way=='turn': ok((a2,a3)==(0,0) and short==0,'all that can be settled together is settled. When nothing moves, nothing more was to be had')
print('\n'+('ALL GOOD' if not bad else f'{len(bad)} PROBLEM(S)')); sys.exit(bool(bad))
