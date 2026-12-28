#!/usr/bin/env python3
"""Agent-written, 2026-12-25. What was told in each run, and had anyone asked. Plain code, apart from the .obl compiler.

    python3 -I obl-20261223/running/sessions/compare.py

"asked" is the test of Release.lean on the port as it stood just before: some question put there already has this answer,
or its opposite, in every rule that still fits what is at the port.
"""
import glob,json,os
H=os.path.dirname(os.path.abspath(__file__)); K=[format(i,'03b') for i in range(8)]; maj=lambda k:int(k.count('1')>=2)
ev=lambda q,g:eval(q,{'__builtins__':{},'other':lambda a,b:a^b,'change':lambda a,b:a&b,'one':1,**{'p'+k:g(i,k) for i,k in enumerate(K)}})
vec=lambda q:[ev(q,lambda i,k:m>>i&1) for m in range(256)]
for d,f in sorted((os.path.dirname(f),f) for f in glob.glob(H+'/run-*/port*.jsonl')):
    left=set(range(256)); asked=[]; n=dict(answers=0,not_asked=0,add_nothing=0,not_true=0); first=None; free=0; un=[]
    for l in open(f):
        x=json.loads(l)
        if 'ask' in x: asked.append(vec(x['ask'])); continue
        if x['is']=='free': free+=1; continue
        v=vec(x['of']); n['answers']+=1; n['not_true']+=ev(x['of'],lambda i,k:maj(k))!=x['is']
        nothing=len({v[m] for m in left})==1; n['add_nothing']+=nothing
        if not nothing and not any(len({v[m]^q[m] for m in left})==1 for q in asked): n['not_asked']+=1; un.append(x['of'])
        left={m for m in left if v[m]==x['is']}
    use={w:sum(l.split()[1:2]==['shows'] for l in open(f'{d}/{w}.log')) for w in('one','two','three') if os.path.exists(f'{d}/{w}.log')}
    print(os.path.basename(d)+os.path.basename(f)[4:-6].replace('-',' port '),n,'| told before anyone asked:',', '.join(un) or 'none','| questions',len(asked),'| "free"',free,'| rules left to a reader of the port',len(left),'| looked at what an answer shows',use)
