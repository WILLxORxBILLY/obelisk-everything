"""Reconstruct by finite comparison, quota and suffix closure. No chart input."""
import json,sys
from pathlib import Path
from itertools import combinations
from functools import reduce
from operator import xor
sys.path.insert(0,str(Path(__file__).resolve().parent.parent/'closure21'))
from search import save
abc='ABCDE'
axes=[36,96,67,99,100]
form=[22,41,73,134,97,146,148,104]
def indices(n):return [i for i in range(n.bit_length()) if n>>i&1]
def mix(xs,m):return reduce(xor,(xs[i] for i in indices(m)),0)
def dot(x,y):return (x&y).bit_count()%2
def pair(x,y):return dot(mix(form,x),y)
def grade(o):return 128^mix(axes,o)
assert [pair(128,x) for x in axes]==[1,0,1,0,0]
assert all(pair(x,y)==(x!=y) for x in axes for y in axes)
def step(h,i):
    o,c,e,s=h
    r=o.bit_count()+2*c.bit_count()
    if i==4:
        if e or r!=4 or pair(grade(o),axes[i]):return
        return o,c,1,s
    if (r==4 and not e) or (c>>i&1) or not pair(grade(o),axes[i]):return
    return o^(1<<i),c|(o&(1<<i)),e,s^((o>>(i+1)).bit_count()%2)
def trap(h):
    o,c,e,s=h
    return c&5==5 and not o&10 and c!=15
def walk(h=(0,0,0,0),w=''):
    if len(w)==9:
        assert h[:3]==(0,15,1)
        yield w,h[3]
    for i,a in enumerate(abc):
        g=step(h,i)
        if g is not None:yield from walk(g,w+a)
def name(x,masks):return sum(dot(x,m)<<i for i,m in enumerate(masks))
def old(w):
    x=sum(1<<(5*k+abc.index(a)) for k,a in enumerate(w))
    x|=(dot(x,64)&dot(x,167943392))<<45
    return name(x,[35325250844965,35225275306373,277294259264,1246748774593])
def labels(ss):
    d={}
    return [d.setdefault(v,len(d)) for v in ss]
def derive():
    terms=dict(walk())
    P=list(dict.fromkeys(w[:k] for w in terms for k in range(10)))
    X=[reduce(step,map(abc.index,w),(0,0,0,0)) for w in P]
    F=labels(tuple((w[len(p):],s)for w,s in terms.items()if w.startswith(p)) for p in P)
    assert labels(X)==F
    assert (len(terms),len(P),len(set(F)))==(44,231,85)
    B={h:i for i,h in zip(F,X)}
    nxt=[];traps=[]
    for w,h,i in zip(P,X,F):
        r=[]
        for j,a in enumerate(abc):
            g=step(h,j)
            if g and trap(g):traps.append(w+a)
            live=w+a in P
            assert live==bool(g and not trap(g))
            r.append(B[g] if live else i)
            if live:assert r[-1]==F[P.index(w+a)]!=i
        nxt.append(r)
    def closure(L):
        out=[]
        while not out or out[-1]!=L:
            out.append(L)
            L=labels((L[k],tuple(L[P.index(w+a)] if w+a in P else -1 for a in abc)) for k,w in enumerate(P))
        return out
    legal=closure([0]*231)
    signed=closure(labels(terms.get(w,-1) for w in P))
    assert signed[-1]==F
    masks=[[7,10,16,35],[7,10,16,33]]
    states=[]
    for i in range(85):
        I=[k for k,f in enumerate(F) if f==i]
        o,c,e,s=X[I[0]]
        ws=[P[k] for k in I]
        assert len({old(w)for w in ws})==len({tuple(nxt[k]) for k in I})==1
        done=int(len(ws[0])==9)
        states.append(dict(id=i,words=ws,o=o,c=c,e=e,s=s,grade=grade(o),sign=done*s,done=done,
            z=[name(c+16*e+32*s,m)for m in masks]+[old(ws[0])],next=nxt[I[0]]))
    for j in range(3):assert len({(x['o'],x['z'][j]) for x in states})==85
    return dict(states=states,words=P,terms=terms,traps=traps,legal=legal,signed=signed,masks=masks,form=form,axes=axes)
data=derive()
states=data['states']
if __name__=='__main__':
    save('rows.json',data)
    p=json.load(open('../closure21/prefix.json'))
    for k in ['words','signed','legal']:assert data[k]==p[k],k
    assert [old(w) for w in data['words']]==p['packed']
    for x in states:
        for w in x['words']:
            k=p['words'].index(w)
            assert x['grade']==p['grade'][k]
            for a,j in enumerate(x['next']):
                n=p['actions'][a][k]
                assert j==(x['id'] if n is None else p['signed'][-1][n])
    print(len(data['terms']),len(data['words']),len(states),len(data['traps']))
    for k in ['legal','signed']:print(k,[len(set(u))for u in data[k]])
    print('PASS independent recursion vs Report 21')
