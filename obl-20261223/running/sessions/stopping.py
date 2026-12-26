#!/usr/bin/env python3
"""Agent-written, 2026-12-26. When could each real session have known that nothing more would come from the other? Plain code.

    python3 -I obl-20261223/running/sessions/stopping.py

Two outputs are open at the end: 100 and 111 in runs 1 and 2, 010 and 111 in run 3. So for one who has told all it had seen, the other's state is some set of the four ways to
fill these two. To say "free" to a question, and to ask it (../../obl/26-Ask.obl), both say: in my state this is not
settled. Each rules out some sets. A session can know when, in every set still left, both are free, and so is
how they compare. Only what the other put after the session last told something new is counted, and the other is taken to
have read what is at the port.
"""
import glob,itertools,json,os,re
H=os.path.dirname(os.path.abspath(__file__)); K=[format(i,'03b') for i in range(8)]; SEEN=('one','two')
maj=lambda k:int(k.count('1')>=2)
W=list(itertools.product((0,1),repeat=2)); val=lambda q,w:eval(q,{'__builtins__':{},'other':lambda a,b:a^b,'change':lambda a,b:a&b,'one':1,**{'p'+k:maj(k) for k in K},'p'+OPEN[0]:w[0],'p'+OPEN[1]:w[1]})
FULL=[F for n in range(1,5) for F in itertools.combinations(W,n)]; open_in=lambda q,F:len({val(q,w) for w in F})>1
for d in sorted(glob.glob(H+'/run-*')):
    OPEN=('010','111') if d.endswith('run-3') else ('100','111'); THREE=('p'+OPEN[0],'p'+OPEN[1],f'other(p{OPEN[0]}, p{OPEN[1]})')
    held={w:[a or b for a,b in re.findall(r'^read seen\d+ = (?:other\(one, (.*)\)|(.*))$',open(f'{d}/{w}.obl').read(),re.M)] for w in SEEN}
    P=[json.loads(l) for l in open(d+'/port.jsonl')]; log={w:[(int(a[0]),a[1].strip(),(a[2] if len(a)>2 else '').strip()) for a in (l.split(' ',2) for l in open(f'{d}/{w}.log')) if len(a)>1] for w in SEEN}
    act={w:[x for x in log[w] if x[1] in('ask','tell','free')] for w in SEEN}
    def deal(i,n):
        if i==len(P): return []
        x=P[i]; k=('ask',x['ask']) if 'ask' in x else ('free' if x['is']=='free' else 'tell',x['of'])
        for w in SEEN:
            if n[w]<len(act[w]) and act[w][n[w]][1:]==k:
                r=deal(i+1,{**n,w:n[w]+1})
                if r is not None: return [(w,act[w][n[w]][0])]+r
    who=deal(0,{'one':0,'two':0})
    for w in SEEN:
        t0=log[w][0][0]; end=log[w][-1][0]; told=set(); left=FULL; quiet=None
        for x,(y,t) in zip(P,who):
            q=x.get('ask') or x['of']
            if y==w and x.get('is') in(0,1) and q in held[w] and q not in told: told.add(q); left=FULL       # it told something new: begin again
            if y!=w and x.get('is') not in(0,1) and len(told)==3 and any('p'+k in q for k in OPEN): left=[F for F in left if open_in(q,F)]
            if quiet is None and all(open_in(q,F) for q in THREE for F in left): quiet=t; k=len(left)
        ws=[(t,n) for (t,o,_),(n,*_) in zip(log[w],log[w][1:]+[(end,)]) if o=='wait' and quiet and t>=quiet]; waits=len(ws)
        print(os.path.basename(d),w,'| ended after',end-t0,'s |',f'could know after {quiet-t0} s, then waited {waits} more times' if quiet else f'could not know: {len(left)} states of the other still fit')
