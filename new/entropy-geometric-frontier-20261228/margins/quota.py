"""Identify the complete fixed-quota prefixes on the actual four-slide inventory."""
import sys,json
from collections import Counter
assert __debug__
a=json.load(sys.stdin);axis=dict(zip("ABCDE",a['axes']))
assert a['axes']==[36,96,67,99,100]and a['form']==[22,41,73,134,97,146,148,104]
def span(w):
    t={0,128}
    for x in w:
        if x!='E':t|={u^axis[x]for u in t}
    return tuple(sorted(t))
def key(w):
    c=tuple(w.count(x)for x in 'ABCDE')
    t=w.replace('E','')
    return c,sum(x>y for i,x in enumerate(t) for y in t[i+1:])%2
def lang(w):
    return tuple(sorted((t[len(w):],v)for t,v in a['terms'].items()if t.startswith(w)))
P={w:r['id']for r in a['states']for w in r['words']}
assert len(P)==231 and set(P)=={w[:i]for w in a['terms'] for i in range(10)}
assert len(set(P.values()))==len(set(map(lang,P)))==len(set(map(key,P)))==85
assert len({(P[w],lang(w),key(w),span(w))for w in P})==85
assert len({key(w)[0]for w in P})==60
d=json.load(open('../cycles/data.json'))
assert all(a['terms'][w]==int(s<0)for w,s in zip(d['routes'],d['S'],strict=True))
def word(e):
    return ['ABCD','ADCB','CBAD','CDAB'][((e>>2)&1)+2*(e&1)]+'E'+['DCBA','DABC','BCDA','BADC'][((e>>3)&1)+2*(e>>5)]
def trace(e):
    w=word(e)
    return tuple(P[w[:k]]for k in range(10))
A=json.load(open('panel.json'))['samples']
t=A['archive']['history']
assert [word(x)for x in t]==d['routes']
assert len(set(map(trace,t)))==16
for k in range(10):
    c=Counter(trace(x)[k]for x in t)
    b={span(word(x)[:k])for x in t}
    print('Cut',k,'states',len(c),'trajectory spans',len(b))
for k,m in A.items():
    if k.startswith('T'):assert Counter(map(trace,t))==Counter(map(trace,m['history']))
print('17 different rim contrasts preserve complete 85-state trace multisets')
for k in ['archive','fourSteps']:
    c=Counter(trace(x)[6]for x in A[k]['history'])
    print(k,'sixth states',sorted(c.items()))
    if k=='archive':base=c
    else:assert base==c
