#!/usr/bin/env python3
"""Agent-written, 2026-12-26. What the questions alone showed in each run, before and apart from any answer. Plain code.

    python3 -I obl-20261223/running/sessions/asked.py

The reader knows who put what, and starts with every rule (256) and every set of outputs that the asker may have seen (256).
A question, and a "free", say: this is free for me. If it is free with more, it is free with less, so it is free with what
was seen at launch. That is the only thing used here.
Runs 1 and 2 only: there each had seen single outputs. In run 3 they had seen how outputs compare, and this count does not fit that.
"""
import glob,itertools,json,os,re
H=os.path.dirname(os.path.abspath(__file__)); K=[format(i,'03b') for i in range(8)]
vec=lambda q:[eval(q,{'__builtins__':{},'other':lambda a,b:a^b,'change':lambda a,b:a&b,'one':1,**{'p'+k:m>>i&1 for i,k in enumerate(K)}}) for m in range(256)]
def free(v):
    """for each set seen S: the rules m for which the question is free"""
    out=[]
    for S in range(256):
        a={}
        for m in range(256): a.setdefault(m&S,set()).add(v[m])
        out.append(frozenset(m for m in range(256) if len(a[m&S])>1))
    return out
flat=lambda v:all(v[a]^v[b]^v[a^b]^v[0]==0 for a in range(256) for b in range(256))
memo={}
SEEN={'one':['000','001','011'],'two':['101','110','010']}
for d in sorted(glob.glob(H+'/run-[12]')):
    P=[json.loads(l) for l in open(d+'/port.jsonl')]; puts={w:[l.split(' ',2)[1:] for l in open(f'{d}/{w}.log') if l.split(' ',2)[1] in('ask','tell','free')] for w in SEEN}
    # who put what: the only way to deal the port's order into the two logs' orders
    def deal(i,a,b):
        if i==len(P): return []
        x=P[i]; op,q=('ask',x['ask']) if 'ask' in x else ('free' if x['is']=='free' else 'tell',x['of'])
        for w,n in(('one',a),('two',b)):
            if n<len(puts[w]) and [op,q]==[s.strip() for s in puts[w][n]]:
                r=deal(i+1,a+(w=='one'),b+(w=='two'))
                if r is not None: return [w]+r
    who=deal(0,0,0); assert who
    for w in SEEN:
        left=[frozenset(range(256))]*256; n=asks=notflat=0; early=None
        for x,y in zip(P,who):
            if y!=w: continue
            if x.get('is') in(0,1):
                if early is None: early=[S for S in range(256) if left[S]]
                continue
            q=x.get('ask') or x['of']
            if q not in memo: memo[q]=(free(vec(q)),flat(vec(q)))
            f,fl=memo[q]; left=[a&b for a,b in zip(left,f)]; n+=1; asks+='ask' in x; notflat+=not fl
        sets=[S for S in range(256) if left[S]]; mine=sum(1<<K.index(k) for k in SEEN[w]); assert mine in sets
        cannot=[k for i,k in enumerate(K) if not any(S>>i&1 for S in sets)]
        print(os.path.basename(d),w,f'| questions {asks}, "free" {n-asks}, that need change {notflat} | sets it may have seen: 256 -> {len(sets)}, before its first answer {len(early or sets)} | shown as not seen: {" ".join(cannot)} | rules left {len(frozenset().union(*left))}, and to one who knows what it had seen {len(left[mine])}')
