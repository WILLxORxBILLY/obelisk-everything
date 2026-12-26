#!/usr/bin/env python3
"""Agent-written, 2026-12-26. When could each real session have known that nothing more would come from the other? Plain code.

    python3 -I obl-20261223/running/sessions/stopping.py

Two outputs are open at the end: 100 and 111 in runs 1 and 2, 010 and 111 after that. So for one who has told all it had seen, the other's state is some set of the four ways to
fill these two. To say "free" to a question, and to ask it (../../obl/26-Ask.obl), both say: in my state this is not
settled. Each rules out some sets. A session can know when, in every set still left, both are free, and so is
how they compare. Only what the other put after the port settled the six outputs that can be had is counted. Then no one keeps
anything back. The other is taken to have read what is at the port.
"""
import glob,itertools,json,os,re
H=os.path.dirname(os.path.abspath(__file__)); K=[format(i,'03b') for i in range(8)]; SEEN=('one','two')
maj=lambda k:int(k.count('1')>=2)
W=list(itertools.product((0,1),repeat=2)); val=lambda q,w:eval(q,{'__builtins__':{},'other':lambda a,b:a^b,'change':lambda a,b:a&b,'one':1,**{'p'+k:maj(k) for k in K},'p'+OPEN[0]:w[0],'p'+OPEN[1]:w[1]})
FULL=[F for n in range(1,5) for F in itertools.combinations(W,n)]; open_in=lambda q,F:len({val(q,w) for w in F})>1
def settled(rec):
    """does what is at the port settle the six outputs that can be had?"""
    left=[m for m in range(256) if all(ev(q,m)==v for q,v in rec)]
    return all(len({m>>K.index(k)&1 for m in left})==1 for k in K if k not in OPEN)
ev=lambda q,m:eval(q,{'__builtins__':{},'other':lambda a,b:a^b,'change':lambda a,b:a&b,'one':1,**{'p'+k:m>>i&1 for i,k in enumerate(K)}})
for d,f in sorted((os.path.dirname(f),f) for f in glob.glob(H+'/run-[1-4]/port*.jsonl')):
    OPEN=('100','111') if d[-1] in '12' else ('010','111'); THREE=('p'+OPEN[0],'p'+OPEN[1],f'other(p{OPEN[0]}, p{OPEN[1]})')
    at=os.path.basename(f)[5:-6]; SEEN={'':('one','two'),'a':('one','two'),'b':('two','three')}[at]
    P=[json.loads(l) for l in open(f)]; log={w:[(int(a[0]),a[1].strip(),(a[2] if len(a)>2 else '').strip()) for a in (l.split(' ',2) for l in open(f'{d}/{w}.log')) if len(a)>1] for w in SEEN}
    act={}
    for w in SEEN:
        act[w]=[]
        for t,o,q in log[w]:
            if o in('ask','tell','free'):
                m=re.fullmatch(r'(.*\S)\s+at\s+(\w+)',q)
                if not m or m[2]==at: act[w].append((t,o,m[1] if m else q))
    # who put what: the only way to deal the port's order into the two logs' orders
    def deal(i,n):
        if i==len(P): return []
        x=P[i]; k=('ask',x['ask']) if 'ask' in x else ('free' if x['is']=='free' else 'tell',x['of'])
        for w in SEEN:
            if n[w]<len(act[w]) and act[w][n[w]][1:]==k:
                r=deal(i+1,{**n,w:n[w]+1})
                if r is not None: return [(w,act[w][n[w]][0])]+r
    who=deal(0,{w:0 for w in SEEN})
    for w in SEEN:
        t0=log[w][0][0]; end=log[w][-1][0]; left=FULL; quiet=None; rec=[]; six=False
        for x,(y,t) in zip(P,who):
            q=x.get('ask') or x['of']
            if x.get('is') in(0,1):
                rec.append((q,x['is']))
                if not six: six=settled(rec); left=FULL
            elif y!=w and six: left=[F for F in left if open_in(q,F)]
            if quiet is None and six and all(open_in(q,F) for q in THREE for F in left): quiet=t; k=len(left)
        waits=sum(1 for t,o,_ in log[w] if o=='wait' and quiet and t>=quiet)
        print(os.path.basename(d),w+(' at port '+at if at else ''),'| ended after',end-t0,'s |',f'could know after {quiet-t0} s, then waited {waits} more times' if quiet else f'could not know: {len(left)} states of the other still fit')
# Run 5: there nothing stays open. When did each have all eight?
d=H+'/run-5'
for w in ('one','two','three'):
    log=[l.split() for l in open(f'{d}/{w}.log')]; t0=int(log[0][0]); end=int(log[-1][0])
    rec=[(a or b,0 if a else 1) for a,b in re.findall(r'^read seen\d+ = (?:other\(one, (.*)\)|(.*))$',open(f'{d}/{w}.obl').read(),re.M)]; done=None; after=0
    for l in log:
        if l[1:2]==['take']:
            m=re.fullmatch(r'([ab]?)(\d+)',l[2]); x=json.loads(open(f"{d}/port-{m[1] or ('a' if w=='one' else 'b')}.jsonl").read().split('\n')[int(m[2])-1]); assert x['number']==int(m[2]); rec.append((x['of'],x['is']))
            if not done and len([m_ for m_ in range(256) if all(ev(q,m_)==v for q,v in rec)])==1: done=int(l[0])
        after+=bool(done and l[1:2]==['tell'])
    print('run-5',w,'| had all eight after',done-t0,'s, then told',after,'more | ended after',end-t0,'s')
