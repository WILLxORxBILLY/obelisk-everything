# The limit as a recovery question: which part of the start recovers what one part does? And what breaks the limit?
import itertools
from collections import Counter
src=open('/tmp/claude-0/s/717049487620/scratchpad/audit4/copy/reach.py').read().split("st=chain(9)")[0]; exec(src)
base=chain(5); zero={i:0 for i in range(9)}
cases=list(itertools.product((0,1,2),repeat=4))              # items 1 to 4 of the chain: as it is, sign turned, or absent
def start(c):
    s=[base[0]]
    for i,k in enumerate(c):
        if k==0: s.append(base[i+1])
        if k==1: s.append((base[i+1][0],base[i+1][1],1))
    return s
ids={}; idx=lambda name,v:ids.setdefault(name,{}).setdefault(v,len(ids[name]))
col={n:[] for n in ('near0','near1','near2','near3','signed1','signed2','signed3','raw2')}
for c in cases:
    X=run(start(c),3,zero)
    for n in range(4): col[f'near{n}'].append(idx(f'near{n}',c[:n]))
    for n in (1,2,3): col[f'signed{n}'].append(idx(f'signed{n}',tuple(sorted(tot(X[n],{0}).items()))))
    r=Counter()
    for (p,b,f),k in X[2].items():
        if b==0: r[p[:2]]+=k
    col['raw2'].append(idx('raw2',tuple(sorted(r.items()))))
o=['# A chain of five things, each other to its neighbours only. Items 1 to 4 are as they are, sign-turned, or absent: 81 starts.',
 '# nearN = the start within N links of thing 0. signedN = the signed total of what descends from thing 0 after N rounds. raw2 = the same by plain count.',
 '# All columns measured by recover.py, item by item.','model Chains {\n  case ['+', '.join(f'c{i}' for i in range(len(cases)))+']\n}']
o+=[f'read {k} = {v}' for k,v in col.items()]
o+=['prove covers(near1, signed1)','prove covers(near2, signed2)','prove covers(near3, signed3)','# one link less is not enough','refute covers(near0, signed1)','refute covers(near1, signed2)','refute covers(near2, signed3)','# plain counts have no such limit','refute covers(near2, raw2)','prove covers(near3, raw2)']
open('reach_force.obl','w').write('\n'.join(o)+'\n'); print('starts',len(cases),{k:len(v) for k,v in ids.items()})
# change one rule at a time: does the start within 2 links still fix the signed total after 2 rounds?
def go(st,n,one_order=False,again=False,nosign=False,keep='target'):
    B0=Counter({(p,i):1 for i,p in st}); cur=Counter(B0)
    for _ in range(n):
        new=Counter(cur if again else B0)
        for (p,a),k in cur.items():
            for (q,b),l in cur.items():
                if B(p,q) and not (one_order and (p[:2]>q[:2])):
                    w=mul(p,q); w=(w[0],w[1],0) if nosign else w; new[(w,b if keep=='target' else a)]+=k*l
        cur=new
    t=Counter()
    for (p,b),k in cur.items():
        if b==0: t[p[:2]]+=-k if p[2] else k
    return tuple(sorted((m,v) for m,v in t.items() if v))
def named(c): return [(0,base[0])]+[(i+1,base[i+1] if k==0 else (base[i+1][0],base[i+1][1],1)) for i,k in enumerate(c) if k<2]
for name,kw in (('as claimed',{}),('actor keeps the trace',dict(keep='actor')),('every pair again each round',dict(again=True)),('one order only',dict(one_order=True)),('no signs',dict(nosign=True))):
    f={}; ok=True
    for c in cases:
        v=go(named(c),2,**kw); ok&=f.setdefault(c[:2],v)==v
    print(f'{name}: the start within 2 links fixes round 2: {ok}')
