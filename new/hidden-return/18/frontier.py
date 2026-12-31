"""Sharp contact, leaf, reference and reset certificates. Input tree is an untrusted witness."""
from bank import *
from collections import Counter,defaultdict
from fractions import Fraction as F
from functools import lru_cache
from math import ceil
def panel(name):
    if name in ('single','join'):
        return {w:n['ask'] for w,n in base['panels'][int(name=='join')]['nodes'].items() if 'ask' in n}
    res={}
    def walk(t,w):
        if isinstance(t,int):return
        q,x,y=t;res[w]=q
        walk(x,w+'0');walk(y,w+'1')
    walk(json.load(open('source/six.json')),'')
    return res
def splits(S):
    return {u[:i] for u in S for i in range(len(u)) if any(v.startswith(u[:i]) and v[i]!=u[i] for v in S if len(v)>i)}
def height(S):
    return max((sum(w.startswith(u) for u in splits(S)) for w in S),default=0)
def group(S,r):
    S=tuple(sorted(S))
    @lru_cache(None)
    def go(X,g):
        if height(X)<=r:return [list(X)]
        if g<=1:return
        for k in range(min(1<<r,len(X)-1),max(1,len(X)-(g-1)*(1<<r))-1,-1):
            for Y in combinations(X[1:],k-1):
                T=X[:1]+Y
                if height(T)>r:continue
                L=go(tuple(sorted(set(X)-set(T))),g-1)
                if L:return [list(T)]+L
    result=go(S,ceil(len(S)/(1<<r)))
    assert result,(r,S)
    return result
def complete(edge,N):
    p=dict(edge)
    for i in set(p)-set(p.values()):
        j=i
        while j in p:j=p[j]
        p[j]=i
    gate=[p.get(i,i) for i in range(N)]
    assert sorted(gate)==list(range(N))
    return gate
def audit(name,W):
    asks=panel(name);N=3*len(asks)+1
    nodes=['']+sorted([u+a for u in asks for a in '01!'],key=lambda v:(len(v),v))
    assert len(set(nodes))==N and all(v in nodes for v in asks)
    gates={a:complete({nodes.index(u):nodes.index(u+a) for u in asks},N) for a in '01!'}
    T=defaultdict(list);paths={};runs=[];bills=Counter()
    for d,bank in W.items():
        w='';cost=0
        while w in asks:
            q=asks[w];cost+=len(expansion[q])
            fail=scan(bank,[8,1,2,3,4,5,6,7],q)
            assert fail['trit']=='!' and fail['clean']
            T[w+'!'].append(d);runs.append((d,w+'!'))
            y=scan(bank,list(range(8)),q)
            assert y['clean'] and y['trit']==str(dot(q,d))
            w+=y['trit']
        paths[d]=w;runs.append((d,w));T[w].append(d);bills[cost]+=1
    assert set(T)==set(nodes)-set(asks)
    classes=defaultdict(list)
    for w,V in T.items():
        if w.endswith('!'):answer='failure '+str(len(w))
        elif V[0] in valid:answer=str(V[0]);assert len(V)==1
        else:answer='reject';assert set(V)<=set(false)
        classes[answer].append(w)
    assert len(classes)==39
    h=max(len(w) for w in T)
    assert h==6
    fidelity=sum(len(T[w])**2 for w in T if '!' not in w)
    expected={'single':(100,6,232),'six':(100,6,240),'join':(97,7,432)}
    assert (N,max(bills),fidelity)==expected[name]
    plans=[]
    for r in range(5):
        groups=[]
        for label,L in sorted(classes.items()):
            for words in group(L,r):
                groups.append(dict(label=label,words=words,branches=sorted(splits(words))))
        groups.sort(key=lambda z:z['label'])
        price=len(groups)
        assert price==([67,50,43,40,39] if name!='join' else [65,50,43,40,39])[r]
        receipt={w:j for j,c in enumerate(groups) for w in c['words']}
        means=defaultdict(int)
        for u,V in T.items():
            if '!' not in u:means[receipt[u]]+=len(V)
        post=sum(x*x for x in means.values())
        assert post==(432 if r else fidelity)
        # A backward command may depend on the charged external label and
        # the current address. A split consumes one fresh, original query.
        controls={};peak=0;rounds=0;paid=0
        for d,w in runs:
            j=receipt[w];G=groups[j];z=w;used=0
            while z:
                a=z[-1];p=z[:-1]
                branch=p in G['branches']
                if branch:
                    assert a!='!'
                    t=scan(W[d],list(range(8)),asks[p])
                    assert t['trit']==a and t['clean']
                used+=branch
                key=(j,p,a if branch else '-')
                assert controls.setdefault(key,z)==z
                assert gates[a].index(nodes.index(z))==nodes.index(p)
                z=p
            peak=max(peak,used);rounds=max(rounds,len(w)+used);paid+=used
        assert peak==r
        plans.append(dict(r=r,price=price,groups=groups,peak=peak,rounds=rounds,paid=paid,
                          post=post,pairs=N*price))
    print(name,N,'points',len(runs),'runs, fidelity numerator',fidelity,'term counts',dict(bills),
          'receipt sizes',[p['price'] for p in plans],'peak scans',[p['rounds'] for p in plans])
    return dict(name=name,nodes=nodes,gate=gates,terminals=T,asks=asks,cost=bills,plans=plans,
                score=fidelity,path=paths,runs=len(runs),points=N)
def check():
    assert len(expansion)==1023
    counts=Counter((parity(q),sum(dot(d,q) for d in false)) for q in menu)
    assert counts=={(0,0):15,(0,8):60,(1,10):80}
    R=[q for q in menu if not any(dot(q,d) for d in false)]
    span={0}
    for q in [75,149,294,568]:span|={u^q for u in span}
    assert span==set(R)|{0}
    assert sorted(Counter(tuple(dot(q,d) for q in (75,149,294,568)) for d in valid).values())==[2]*16
    # r-dependent covering lower bound, taking rounding loss in early levels.
    for L in [33,34]:
        for r in range(5):
            z=1<<r
            assert (max(6,r+ceil((L-1-((1<<r)-1))/z)))==([32 if L==33 else 33,17,10,7,6][r])
    W=banks()
    save('frontier',dict(menus=expansion,programs=[audit(j,W) for j in ['single','six','join']]))
if __name__=='__main__':check()
