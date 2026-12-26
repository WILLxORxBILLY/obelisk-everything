#!/usr/bin/env python3
"""Agent-written, 2026-12-26. The Obelisk algorithm run on the record of run 6. Plain code; facts there are all made by other.

    python3 -I obl-20261223/running/sessions/algorithm.py [run-6|run-7|run-8]

Formulate: X = the 256 rules, S = each state, T = each one's question. Test: does S force T? Does the whole? Where is the
least repair: which state forced which version of T, and through which ports would the question have had to pass?
"""
import itertools,json,os,re
import sys
H=os.path.dirname(os.path.abspath(__file__)); d=H+'/'+(sys.argv[1] if len(sys.argv)>1 else 'run-6'); K=[format(i,'03b') for i in range(8)]
def vec(q):
    if 'change' in q: return None
    v=0
    for k in re.findall(r'p([01]{3})',q): v^=1<<K.index(k)
    return v
def span(vs):
    out={0}
    for v in vs: out|={x^v for x in out}
    return out
FACT=re.compile(r'^read (seen|told|kept)\d+ = (?:other\(one, (.*)\)|(.*))$',re.M)
def held(text,kinds=('seen','told','kept')): return [vec(a or b) for k,a,b in FACT.findall(text) if k in kinds]
# what each saw at launch: launch.sh, the row of runs 4, 6 and 7. Taken from there, because a state may let go of what it saw
seen={'one':[vec('other(p000, p001)'),vec('other(p011, p100)')],'two':[vec('other(p100, p101)'),vec('other(other(p000, p011), p110)')],'three':[vec('other(p101, p110)'),vec('other(p001, p011)')]}
assert all(set(held(open(f'{d}/{w}.obl').read(),('seen',)))<=set(seen[w]) for w in seen)
end={w:held(open(f'{d}/{w}.obl').read()) for w in ('one','two','three')}
import glob
port={os.path.basename(f)[5:-6]:[(vec(x['of']),x['is']) for x in map(json.loads,open(f)) if x.get('is') in(0,1)] for f in sorted(glob.glob(d+'/port-*.jsonl'))}
name=lambda v:' + '.join(k for i,k in enumerate(K) if v>>i&1) or '0'
allseen=span(v for w in seen for v in seen[w])
whole=span([v for w in end for v in end[w]]+[v for p in port for v,_ in port[p]])
print('1. Conservation on the record: the whole at the end holds exactly what the three saw:',whole==allseen,f'({len(allseen).bit_length()-1} directions)')
print('   What reached the ports:',{p:len(span(v for v,_ in port[p])).bit_length()-1 for p in port},'directions, of',len(allseen).bit_length()-1)
Q={'run-6':{'one':'p011','two':'p100','three':'p001'},'run-7':{'one':'p011','two':'p100','three':'p001'},'run-8':{'one':'p011','two':'p100','three':'p001'}}[os.path.basename(d)]
ports_of={'one':'a','two':'ab','three':'b'} if not d.endswith('run-8') else {'one':'xz','two':'xy','three':'yz'}
for w,q in Q.items():
    t=vec(q); mine=span(end[w]); V={x^t for x in mine}
    print(f'\n2. {w}: its question {q}. Its state forces it: {t in mine}. The whole forces it: {t in allseen}. It has {len(V)} versions')
    for o in ('one','two','three'):
        if o==w: continue
        direct=V&span(end[o]); share=set(ports_of[w])&set(ports_of[o])
        via=set() if 'two' in (w,o) else {v for v in V for u in span(end['two']) if v^u in span(end[o])}
        print(f'   {o}, as it ended, forced {len(direct)} of them'+(' directly' if share else f', but they share no port; passed on and turned by the middle, {len(via)}'))
    if w=='two':
        both={v for v in V for u in span(end['one']) if v^u in span(end['three'])}
        print(f'   one and three together forced {len(both)}: a part from each side, joined by the middle')
