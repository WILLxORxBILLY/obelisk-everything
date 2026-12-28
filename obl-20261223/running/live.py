#!/usr/bin/env python3
"""Agent-written, 2026-12-25. Launch some runners, wait until all is quiet, and look. The looking is the test's, not theirs.

    python3 -I obl-20261223/running/live.py COMPILER [times]
"""
import importlib.util,json,os,shutil,signal,subprocess,sys,tempfile,time
from concurrent.futures import ThreadPoolExecutor
H=os.path.dirname(os.path.abspath(__file__)); sp=importlib.util.spec_from_file_location('runner',H+'/runner.py'); R=importlib.util.module_from_spec(sp); sp.loader.exec_module(R)
EXE=os.path.abspath(sys.argv[1]); N=int(sys.argv[2]) if len(sys.argv)>2 else 8
def live(who,ports,stop=None,way='own'):
    """who: name -> (what it has seen, its question). ports: name -> who holds it. stop: end this one midway and launch again from memory.obl"""
    d=tempfile.mkdtemp(); run={}
    for p in ports: os.mkdir(f'{d}/{p}')
    def go(w): return subprocess.Popen([sys.executable,'-I',H+'/runner.py',EXE,f'{d}/{w}',way]+[f'{d}/{p}' for p in ports if w in ports[p]],stdout=subprocess.DEVNULL,stderr=open(f'{d}/{w}/err','w'))
    for w,(sees,need) in who.items(): os.mkdir(f'{d}/{w}'); open(f'{d}/{w}/memory.obl','w').write(R.first(sees,need)); run[w]=go(w)
    puts=lambda:sorted((os.path.getmtime(f'{d}/{p}/{f}'),p,open(f'{d}/{p}/{f}').read()) for p in ports for f in os.listdir(f'{d}/{p}') if f.endswith('.put'))
    # quiet, as in Growth.lean: each has read all that is at its ports and has nothing to put. Not a clock
    count=lambda:{p:sum(f.endswith('.put') for f in os.listdir(f'{d}/{p}')) for p in ports}
    def quiet():
        c=count()
        for w in who:
            try: n=int(open(f'{d}/{w}/still').read())
            except (FileNotFoundError,ValueError): return False
            if n!=sum(c[p] for p in ports if w in ports[p]): return False
        return c==count()
    t,again=time.time(),not stop
    while not(again and quiet()):
        if not again and len(puts())>=2:
            run[stop].kill(); run[stop].wait(); again=True
            if os.path.exists(f'{d}/{stop}/still'): os.remove(f'{d}/{stop}/still')
            run[stop]=go(stop)
        for w,r in run.items(): assert r.poll() is None,open(f'{d}/{w}/err').read()
        assert time.time()-t<100,'not quiet after 100 s'
        time.sleep(.03)
    for r in run.values(): r.kill(); r.wait()
    out={}
    for w in who:
        e=open(f'{d}/{w}/err').read(); assert not e,e
        s=open(f'{d}/{w}/memory.obl').read(); o=R.Obl(EXE,f'{d}/{w}'); f=o.force(s,['need']+R.P); out[w]=(f[0],tuple(f[1:]),s,os.path.exists(f'{d}/{w}/refused'))
    # what the ports show, as a record of its own: start from nothing, add only what was put
    s=R.first([], 'unit')
    ps=puts()
    for _,_,x in ps:
        x=json.loads(x)
        if x.get('is') in (0,1) and R.OK.fullmatch(x['of']): s=R.narrow(s,x['of'],x['is'],'put')
    pub=R.Obl(EXE,d).force(s,R.P); shutil.rmtree(d); return out,tuple(pub),tuple(x for *_,x in ps)
def many(title,n,**k):
    with ThreadPoolExecutor(4) as x: L=list(x.map(lambda _:live(**k),range(n)))
    ends={tuple((w,v[0],v[1]) for w,v in o.items()) for o,_,_ in L}; ways={t for _,_,t in L}
    print(f'\n{title}\n  runs {n}, different orders of what was put {len(ways)}, different ends {len(ends)}'); return L,ends
ONLY=len(sys.argv)>4
bad=[]
def ok(c,m): print(('  ok    ' if c else '  FAIL  ')+m); c or bad.append(m)
# the rule that is out there: 00 gives 0, 01 gives 1, 10 gives 1, 11 gives 0
W=dict(p0=0,p1=1,p2=1,p3=0); see=lambda *a:[(x,W[x]) for x in a]

def named():
    L,E=many('1. Two, one port. A has seen p0, p1 and asks: are p2 and p3 different? B has seen p2, p3 and asks p0.',N,who={'A':(see('p0','p1'),'other(p2, p3)'),'B':(see('p2','p3'),'p0')},ports={'k':'AB'})
    o,pub,_=L[0]; ok(len(E)==1 and o['A'][0]==1 and o['B'][0]==0,'each ends with its own question answered, whatever the order')
    ok(o['A'][1]==(0,1,'free','free'),'A knows that p2 and p3 differ, and not what they are: it was told its answer and no more')
    ok(all(p==(0,'free','free','free') for _,p,_ in L),'all that was put at the port shows p0, and that p2 and p3 differ. p1, p2 and p3 themselves are free to anyone who reads it')
    L,E=many('2. Three, two ports. A has seen nothing and asks: are p0 and p2 both yes, turned over? B has seen p1, p2. C has seen p0. No one has the whole.',N,who={'A':([],'change(other(unit, p0), p2)'),'B':(see('p1','p2'),'p2'),'C':(see('p0'),'p0')},ports={'k':'AB','j':'AC'})
    ok(len(E)==1 and L[0][0]['A'][0]==1,'A hears that the whole is free, asks for the parts it turns on, and gets its answer')
    ok(all(o['A'][1][1]=='free' for o,_,_ in L),'it never asks p1, which its question does not turn on, and never learns it')
    L,E=many('3. C asks p1. Only A has it. C and A hold no port together. B, between them, does not ask it.',N,who={'A':(see('p0','p1'),'p0'),'B':(see('p2'),'p2'),'C':(see('p3'),'p1')},ports={'k':'AB','j':'BC'})
    ok(len(E)==1 and L[0][0]['C'][0]=='free','C ends with its question free, and nothing false in its memory')
    L,E=many('   The same three, and now C and A hold a port together.',N,who={'A':(see('p0','p1'),'p0'),'B':(see('p2'),'p2'),'C':(see('p3'),'p1')},ports={'k':'AB','j':'BC','l':'AC'})
    ok(len(E)==1 and L[0][0]['C'][0]==1,'C has its answer')
    L,E=many('4. As in 2, and A is stopped midway and launched again with memory.obl and nothing else.',N,stop='A',who={'A':([],'change(other(unit, p0), p2)'),'B':(see('p1','p2'),'p2'),'C':(see('p0'),'p0')},ports={'k':'AB','j':'AC'})
    ok(len(E)==1 and L[0][0]['A'][0]==1,'the same end. What it is to go on is all in the present state')
    L,E=many('5. Two that do not fit: B has p1 = 1 and C has p1 = 0. A asks p1 of both.',max(N,12),who={'A':([],'p1'),'B':([('p1',1)],'p1'),'C':([('p1',0)],'p1')},ports={'k':'AB','j':'AC'})
    ok({o['A'][0] for o,_,_ in L}<={0,1} and all(o['B'][0]==1 and o['C'][0]==0 for o,_,_ in L),'A takes the one that comes first, and B and C keep what they have')
    print('  note   ends seen for A:',sorted({o['A'][0] for o,_,_ in L}),'. Here the order does matter: "any order, same end" needs one case that fits all')
    L,E=many('6. A row: C has p0. B asks p0, and A asks p0. A and C hold no port together.',max(N,16),who={'A':([],'p0'),'B':([],'p0'),'C':(see('p0'),'p0')},ports={'k':'AB','j':'BC'})
    ok(len(E)==1 and L[0][0]['A'][0]==0,'what B is told, B can tell. A has its answer in every order')
    k=dict(who={'A':([],'other(p0, p2)'),'B':(see('p0'),'p0'),'C':(see('p2'),'p2'),'E':([('other(p0, p2)',W['p0']^W['p2'])],'unit'),'D':([],'p2')},ports={'k':'AB','j':'AC','m':'AE','l':'AD'})
    L,E=many('8. A asks: are p0 and p2 different? E has just that. B has p0 and C has p2. D holds a port with A only, and asks p2. Each asks for itself only.',max(N,20),**k)
    ok({o['A'][0] for o,_,_ in L}=={1},'A has its answer in every order')
    print('  note   ends seen for D:',sorted(map(str,{o['D'][0] for o,_,_ in L})),'. If A hears E first it needs no more, and never learns what D asks')
    L,E=many('   The same, and each also asks on what is asked of it.',max(N,20),way='all',**k)
    ok(len(E)==1 and L[0][0]['D'][0]==1,'D has its answer in every order'); ok(L[0][0]['A'][1][2]==1,'and A has learned p2, which it did not need')
if __name__=='__main__':
    if not ONLY: named()
    # 9. any groups at all
    import random,itertools
    rnd=random.Random(int(sys.argv[3]) if len(sys.argv)>3 else 1); G=24; K=4
    def group():
        w=[rnd.randint(0,1) for _ in range(4)]; n=rnd.randint(2,4); names='ABCD'[:n]
        leaf=lambda:rnd.choice(R.P); q=lambda:rnd.choice([leaf(),f'other({leaf()}, {leaf()})',f'change({leaf()}, {leaf()})',f'change(other(unit, {leaf()}), {leaf()})'])
        val=lambda e:eval(e,{'other':lambda a,b:a^b,'change':lambda a,b:a&b,'unit':1,**dict(zip(R.P,w))})
        who={}
        for x in names: who[x]=([(e,val(e)) for e in (q() for _ in range(rnd.randint(0,2)))],q())
        ports={f'k{i}':a+b for i,(a,b) in enumerate(itertools.combinations(names,2)) if rnd.random()<.6}
        return who,ports,val
    S=[group() for _ in range(G)]
    for way in ('own','all'):
        same=parts=true=got=tot=0
        with ThreadPoolExecutor(4) as x: Z=list(x.map(lambda a:live(a[0],a[1],way=way)[0],[g for g in S for _ in range(K)]))
        for i,(who,ports,val) in enumerate(S):
            z=Z[i*K:i*K+K]; parts+=len({tuple((w,v[0],v[1]) for w,v in o.items()) for o in z})==1; same+=len({tuple((w,v[0]) for w,v in o.items()) for o in z})==1
            true+=all(v[0] in('free',val(who[w][1])) for o in z for w,v in o.items()); tot+=len(who); got+=sum(v[0]!='free' for v in z[0].values())
        print(f'\n9. {G} groups at random, {K} runs each. All that was seen fits one case. '+('Each asks for itself only.' if way=='own' else 'Each also asks on what is asked of it.'))
        ok(true==G,f'nothing false was ever taken: {true} of {G}')
        if way=='all': ok(parts==G,f'the order made no difference at all, not even to what was learned on the way: {parts} of {G}')
        else: print(f'  note   every question ended the same in {same} of {G} groups, and all that was learned was the same in {parts}')
        print(f'  note   {got} of {tot} questions were answered')
    print('\n'+('ALL GOOD' if not bad else f'{len(bad)} PROBLEM(S)')); sys.exit(bool(bad))
