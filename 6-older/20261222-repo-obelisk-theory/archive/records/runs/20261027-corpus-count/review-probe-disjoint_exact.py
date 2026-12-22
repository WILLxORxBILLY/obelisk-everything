"""Probe (starscream, tracker #81): exact essay-disjoint counts under two readings.
trimmed: each (writer, subject) stand contributes at most one sub-stand of k distinct dates (all its essays on those dates), sub-stands share no essay  [count81.py's reading, exact]
whole:   whole stands share no essay  [literal reading of predictions.md 1.3 'stands that share no document']
split:   a stand may be split into several disjoint k-look sub-stands (adversarial; upper side)"""
import sys, itertools, runpy
from collections import defaultdict
sys.argv=[sys.argv[1]]
g = runpy.run_path(sys.argv[0], run_name='probe')
ESS=g['ESS']; stands=g['stands']; w1=g['writer_w1']; DOCS=g['DOCS']
def exact_trim(st,k):
    cand=[(key,v) for key,v in st.items() if v['looks']>=k]
    opts=[]
    for key,v in cand:
        byd=defaultdict(set)
        for e in v['essays']: byd[ESS[e]].add(e)
        o=[frozenset().union(*[byd[d] for d in combo]) for combo in itertools.combinations(sorted(byd),k)]
        opts.append((key,o))
    best=[0,None]
    def rec(i,used,n,ch):
        if n+(len(opts)-i)<=best[0]: return
        if i==len(opts):
            best[0]=n; best[1]=list(ch); return
        key,o=opts[i]
        for s in o:
            if not (s&used):
                ch.append(key); rec(i+1,used|s,n+1,ch); ch.pop(); break_=None
                break  # first disjoint option suffices? no -- options differ; do full search below
        rec(i+1,used,n,ch)
    # full search (no break) is exponential for big stands; prune by using only options; small enough
    def rec2(i,used,n,ch):
        if n+(len(opts)-i)<=best[0]: return
        if i==len(opts):
            best[0]=n; best[1]=list(ch); return
        key,o=opts[i]
        tried=set()
        for s in o:
            if s&used: continue
            rec2(i+1,used|s,n+1,ch+[key])
            if best[0]==n+(len(opts)-i): return
        rec2(i+1,used,n,ch)
    rec2(0,frozenset(),0,[])
    return best
def exact_whole(st,k):
    cand=[(key,frozenset(v['essays'])) for key,v in st.items() if v['looks']>=k]
    best=0
    for r in range(len(cand),0,-1):
        for combo in itertools.combinations(cand,r):
            u=set(); ok=True
            for _,s in combo:
                if s&u: ok=False;break
                u|=s
            if ok: return r,[c[0] for c in combo]
    return 0,[]
def maxsplit(st,k):
    # greedy upper-ish: per stand, floor(looks/k) sub-stands if no sharing; report sum over stands (ignores sharing)
    return sum(v['looks']//k for v in st.values() if v['looks']>=k)
disp=lambda kk: 'disputed' in DOCS[kk]['flags']
for nm,sub in [('b-unit',g['subjects_b']('unit')),('b-unit shown-only',g['subjects_b']('unit',False)),('b-section',g['subjects_b']('section')),('b-section shown-only',g['subjects_b']('section',False))]:
    for dn,dr in [('W1',lambda kk: False),('W1 disputed dropped',disp)]:
        st=stands(sub,w1,dr)
        for k in (4,6):
            t=exact_trim(st,k); w=exact_whole(st,k)
            print(f'{nm:22s} {dn:20s} k={k}: all={sum(1 for v in st.values() if v["looks"]>=k)} exact-trimmed={t[0]} whole-stand-disjoint={w[0]} split-sum(no sharing check)={maxsplit(st,k)}')
            if nm=='b-section' and dn=='W1' and k==4: print('    whole-disjoint choice:', w[1])
